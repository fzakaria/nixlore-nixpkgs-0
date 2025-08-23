From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 10:15:10 +0000
Message-ID: <432251.c3216672640@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216672640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch Linux sets it to /run/gdm, not /run: https://gitlab.archlinux.org/archlinux/packaging/packages/gdm/-/blob/main/PKGBUILD?ref_type=heads#L85

As does Fedora : https://src.fedoraproject.org/rpms/gdm/blob/rawhide/f/gdm.spec#_114
