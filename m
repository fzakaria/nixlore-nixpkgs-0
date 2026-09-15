From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 11:06:23 +0000
Message-ID: <557896.rc4014872372@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4013666525@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4013666525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4014872372
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/0002-Don-t-include-sys-cdefs-on-Musl.patch b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/patches/0002-Don-t-include-sys-cdefs-on-Musl.patch
> @@ -0,0 +1,32 @@
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Thu, 13 Aug 2026 20:26:09 -0400
> +Subject: [PATCH 2/2] =?UTF-8?q?Don=E2=80=99t=20include=20<sys/cdefs>=20on?=

I generated most of these patches with `git format-patch`. This encoding is because I used a “’” in my commit message. AFAIK that’s how UTF-8 is encoded in email subjects.
