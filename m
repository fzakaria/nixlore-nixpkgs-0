From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build aarch64-linux flake
Date: Tue, 16 Dec 2025 08:05:38 +0000
Message-ID: <471282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471282
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to set up a Raspberry Pi using NixOS. I got it running initially, but when I tried to integrate it into my flake setup it started failing with:

```
error:
       … while setting up the build environment

       error: getting attributes of path '/nix/store/5pcm0r8gs9x5wcj391axfh3wr1m8gdrf-stub-ld-aarch64-unknown-linux-musl': No such file or directory
```

All I did was copy the `/etc/nixos/configuration.nix` and `/etc/nixos/hardware-configuration.nix` into my flake repo, and add a new output with `system = "aarch64-linux";` that loads the `configuration.nix`. Even with just that change, it still fails. It was working fine before I turned it into a flake, so I'm not sure why it has started doing it now.

I am using unstable nixpkgs (09b8fda8959d761445f12b55f380d90375a1d6bb). I don't have an easy link to my config, but I can try to extract parts if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471282
