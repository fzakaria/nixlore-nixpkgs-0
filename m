From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceph 19.2.3
Date: Tue, 29 Jul 2025 21:36:13 +0000
Message-ID: <429445.rc2241067293@nixpkgs.nixlore.dev>
In-Reply-To: <429445.patch.6e2e0153b07d@nixpkgs.nixlore.dev>
References: <429445@nixpkgs.nixlore.dev> <429445.patch.6e2e0153b07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429445#discussion_r2241067293
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -372,14 +373,6 @@ rec {
> [...]
> -      (fetchpatch2 {
> -        name = "ceph-s3select-arrow-18-compat.patch";
> -        url = "https://github.com/ceph/s3select/commit/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05.patch";
> -        hash = "sha256-21fi5tMIs/JmuhwPYMWtampv/aqAe+EoPAXZLJlOvgo=";
> -        stripLen = 1;
> -        extraPrefix = "src/s3select/";
> -      })
> -

Is that one known to not be needed anymore, or is that an educated guess based on "it builds"?
Either is fine by me, just asking out of curiosity.

Again, I don't have *s3select* in use so I couldn't run any meaningful tests anyway.
