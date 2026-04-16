From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] linuxPackages.bcachefs: allow kernel 7.0; bcachefs-tools: 1.36.1 -> 1.37.4
Date: Thu, 16 Apr 2026 23:44:43 +0000
Message-ID: <510522.c4264178391@nixpkgs.nixlore.dev>
In-Reply-To: <510522@nixpkgs.nixlore.dev>
References: <510522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510522#issuecomment-4264178391
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/510522/merge#bcachefs-tools.passthru.tests.bcachefsSimple --print-out-paths
/nix/store/vjqkkl6nfchs75mr3bsq897kw36izkfv-vm-test-run-installer-bcachefs-simple

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/510522/merge#bcachefs-tools.passthru.tests.bcachefsMulti --print-out-paths
/nix/store/64fxc1sg4xb8d9vdaw9dm59hfzfs04fr-vm-test-run-installer-bcachefs-multi

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/510522/merge#bcachefs-tools.passthru.tests.bcachefsEncrypted --print-out-paths
/nix/store/5k5fq3iwb3wsvpahwxbgq6xmhkfgw77y-vm-test-run-installer-bcachefs-encrypted

[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/510522/merge#bcachefs-tools.passthru.tests.smoke-test --print-out-paths
/nix/store/lk046wxf53z2wvj1j1ifmpknnkcnl8nc-vm-test-run-bcachefs
```
