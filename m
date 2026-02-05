From: "PartlyAwesome" <PartlyAwesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.11.0 -> 1.12.1
Date: Thu, 05 Feb 2026 20:47:22 +0000
Message-ID: <480622.c3856105970@nixpkgs.nixlore.dev>
In-Reply-To: <480622@nixpkgs.nixlore.dev>
References: <480622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480622#issuecomment-3856105970
X-GitHub-Login: PartlyAwesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting nix store hash the bot came up with is wrong, but the version built and runs as expected.
```
hayley@main ~> nix build github:r-ryantm/nixpkgs/cb2ce44bfb0b759cd369112b72ab24836ce9b2a0#protonmail-desktop
hayley@main ~> ls -la /nix/store/rkr15zc5nxf6ym7xp03d4shph194iw4f-protonmail-desktop-1.12.1
               ls -la /nix/store/rkr15zc5nxf6ym7xp03d4shph194iw4f-protonmail-desktop-1.12.1/bin
ls: cannot access '/nix/store/rkr15zc5nxf6ym7xp03d4shph194iw4f-protonmail-desktop-1.12.1': No such file or directory
ls: cannot access '/nix/store/rkr15zc5nxf6ym7xp03d4shph194iw4f-protonmail-desktop-1.12.1/bin': No such file or directory
hayley@main ~ [2]> ls -la /nix/store/bhxiwc3qkzbsjc2d63i17fx3f5qkj7cm-protonmail-desktop-1.12.1
total 0
dr-xr-xr-x 1 root root        16 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 9960736 Feb  5 20:40 ..
dr-xr-xr-x 1 root root        22 Jan  1  1970 bin
dr-xr-xr-x 1 root root        80 Jan  1  1970 share
hayley@main ~> ls -la /nix/store/bhxiwc3qkzbsjc2d63i17fx3f5qkj7cm-protonmail-desktop-1.12.1/bin
total 4
dr-xr-xr-x 1 root root  22 Jan  1  1970 .
dr-xr-xr-x 1 root root  16 Jan  1  1970 ..
-r-xr-xr-x 2 root root 511 Jan  1  1970 proton-mail
```
https://github.com/user-attachments/assets/475a7ba7-4926-4bf7-b7ae-24c5614d5131
