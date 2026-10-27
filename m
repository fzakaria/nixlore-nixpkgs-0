From: "MadeInShineA" <MadeInShineA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 27 Oct 2026 11:59:25 +0000
Message-ID: <575192.c6441327494@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6441327494
X-GitHub-Login: MadeInShineA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another affected package: `linux-6.18.58-modules.drv`

```
error: Cannot build '/nix/store/jwp07jnvh1gky3x2ii13kpsqcvk767f8-linux-6.18.58-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/v8r7kfrs3sidzln64sdvgh42yks3rb6z-linux-6.18.58-modules
       Last 5 log lines:
       > structuredAttrs is enabled
       > created 16 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.58
       > cat: extra/gcadapter_oc.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/jwp07jnvh1gky3x2ii13kpsqcvk767f8-linux-6.18.58-modules.drv
error: Cannot build '/nix/store/yf3isykqwcn9w4rvggb750w25ca4wgyh-nixos-system-laptop-host-26.11.20261023.3ec6363.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iz2y73bi4d5j8s9sshpfpv1k532dw595-nixos-system-laptop-host-26.11.20261023.3ec6363
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."laptop-host".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
