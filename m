From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: fix permissions on pcscd user
Date: Sat, 09 May 2026 21:28:43 +0000
Message-ID: <501325.c4413711746@nixpkgs.nixlore.dev>
In-Reply-To: <501325@nixpkgs.nixlore.dev>
References: <501325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501325#issuecomment-4413711746
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a nitrokey rather than a yubikey but it does not seem to belong to this group:
```
getfacl : suppression du premier « / » des noms de chemins absolus
# file: dev/usb/hiddev2
# owner: root
# group: root
user::rw-
user:symphorien:rw-
group::---
mask::rw-
other::---
```
do you know what udev rule is responsible for setting the group to usb? The ones in ccid added by this module only assign to group pcscd.
