From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MPV: using both custom scripts and a custom ffmpeg package?
Date: Wed, 29 Jul 2026 03:01:13 +0000
Message-ID: <546938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546938
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mp/mpv-unwrapped/package.nix
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mp/mpv/package.nix

It looks like `mpv-unwrapped` doesn't have a `scripts` attribute and `mpv` doesn't have an `ffmpeg` attribute. I'm wondering why that is, if its intentional or just an oversight, if the former then why I couldn't do both (I'm no nix expert).

@-ing all the mpv maintainers: @uninsane @fpletz @SchweGELBin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546938
