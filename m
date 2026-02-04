From: "PartlyAwesome" <PartlyAwesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.11.0 -> 1.12.1
Date: Wed, 04 Feb 2026 14:53:15 +0000
Message-ID: <480622.c3847928624@nixpkgs.nixlore.dev>
In-Reply-To: <480622@nixpkgs.nixlore.dev>
References: <480622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480622#issuecomment-3847928624
X-GitHub-Login: PartlyAwesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this update, built with `nix build github:r-ryantm/nixpkgs/ac2851a446b0989372ceb768712be005a23a805c#protonmail-desktop`.
```
hayley@main ~> ls -la /nix/store/5wjl8l8gd471yh3fl1vk7w62hji59r8y-protonmail-desktop-1.12.0
               ls -la /nix/store/5wjl8l8gd471yh3fl1vk7w62hji59r8y-protonmail-desktop-1.12.0/bin
total 0
dr-xr-xr-x 1 root root        16 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 9833792 Feb  4 14:04 ..
dr-xr-xr-x 1 root root        22 Jan  1  1970 bin
dr-xr-xr-x 1 root root        80 Jan  1  1970 share
total 4
dr-xr-xr-x 1 root root  22 Jan  1  1970 .
dr-xr-xr-x 1 root root  16 Jan  1  1970 ..
-r-xr-xr-x 2 root root 511 Jan  1  1970 proton-mail
```
Screenshot:
https://github.com/user-attachments/assets/ded6b24e-30f1-44e9-ad08-3bde1108deb3
