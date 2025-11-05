From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoppscotch: 25.9.1-0 -> 25.10.0-0
Date: Wed, 05 Nov 2025 05:13:24 +0000
Message-ID: <457977.c3489380192@nixpkgs.nixlore.dev>
In-Reply-To: <457977@nixpkgs.nixlore.dev>
References: <457977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457977#issuecomment-3489380192
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ took 14s
❯ nurl "https://github.com/hoppscotch/releases/releases/download/v$Version/Hoppscotch_linux_x64.AppImage" -H
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:hoppscotch/releases/f0b14e2f69352f59f75c162ac0f822a3b3fe6e41
sha256-epRQjlSzVbSRXUvvL80B35k0y5MjD9XJlVPVKufCmmM=

~
 ❯ nix-prefetch-url "https://github.com/hoppscotch/releases/releases/download/v$Version/Hoppscotch_linux_x64.AppImage"
path is '/nix/store/58a72f6znyaqll5g2nzcypm5a8p36kp3-Hoppscotch_linux_x64.AppImage'
0r64qknijsym37xm9vx4gcxh2y1v1jlnr9p2ibla5c6gfc63sf42
```

Can i get some help? I tried updating the hashes , and just to be sure i checked the preexisting hash for the app-image and they don't much , so i guess if i did the same for other Sources i will get a "wrong" hash.

What am i doing wrong , its been a while since i contributed.
