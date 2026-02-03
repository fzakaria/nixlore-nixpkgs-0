From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Tue, 03 Feb 2026 04:57:45 +0000
Message-ID: <434122.c3839057767@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#issuecomment-3839057767
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `qemu-aarch64` lack support for the user namespace?

It appears so. This [bug report](https://gitlab.com/qemu-project/qemu/-/issues/871), although originally for `x86_64`, is also reproducible on `qemu-aarch64` in my environment.
