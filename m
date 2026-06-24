From: "Sntx626" <Sntx626@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openblas
Date: Wed, 24 Jun 2026 08:36:37 +0000
Message-ID: <534670.c4787398112@nixpkgs.nixlore.dev>
In-Reply-To: <534670@nixpkgs.nixlore.dev>
References: <534670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534670#issuecomment-4787398112
X-GitHub-Login: Sntx626
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've let this build overnight on a 7950X and sufficient RAM - my room is now warmed then wanted.

https://github.com/user-attachments/assets/b4a921ee-29fa-4321-9817-5959ff7a8ac6
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.4
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sntx/.config/nix/nix.conf:/nix/store/d8r0h4x6mg78qjqcqnn56ljf44fphx95-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sntx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sntx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sntx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04fzclc8sa1ziv056i3ljnj9qy5kabay-lix-2.93.4/share`
 - nixpkgs: `/nix/store/cckbw1nrhmgbagsdbv976fb5wm3ssqcb-source`
```
