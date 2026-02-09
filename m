From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Mon, 09 Feb 2026 23:56:13 +0000
Message-ID: <488767.c3874519819@nixpkgs.nixlore.dev>
In-Reply-To: <488767@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#issuecomment-3874519819
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems many other distributions include numpy in the build for pyside6

https://gitlab.archlinux.org/archlinux/packaging/packages/pyside6/-/blob/main/PKGBUILD?ref_type=heads
https://src.fedoraproject.org/rpms/python-pyside6/blob/rawhide/f/python-pyside6.spec
https://packages.ubuntu.com/source/resolute/pyside6

and freebsd has numpy in shiboken6

https://cgit.freebsd.org/ports/tree/devel/shiboken6/Makefile

I think it is fine to enable by default :+1:
