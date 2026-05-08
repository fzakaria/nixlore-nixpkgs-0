From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Fri, 08 May 2026 22:12:48 +0000
Message-ID: <495788.c4410214548@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4410214548
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin Thanks for the swift response.

One last suggestion to avoid similar issues in the future: You might want to point `grub.device` to a `/dev/disk/by-id/` stable symlink of the device holding the BOOT partition. The detection order and hence numbering of /dev/nvmeXn1 devices is not always stable, the id-symlinks are.
