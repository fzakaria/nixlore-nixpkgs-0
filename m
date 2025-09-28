From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: broken suspend with powerManagement
Date: Sun, 28 Sep 2025 04:11:56 +0000
Message-ID: <446671.c3342260710@nixpkgs.nixlore.dev>
In-Reply-To: <446671@nixpkgs.nixlore.dev>
References: <446671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446671#issuecomment-3342260710
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strange - I just tried `nixosConfigurations.quiver.pkgs.linuxPackages.nvidiaPackages.latest` and it has the properly patched shebang, but the actual system toplevel still contains services using an unpatched nvidia-sleep script.

my config is [here](https://git.atagen.co/atagen/nix) if it can provide any insight (flake is only used for pinning, system itself is built with `nix build -f ./entry.nix nixosConfigurations.quiver.config.system.build.toplevel`).
