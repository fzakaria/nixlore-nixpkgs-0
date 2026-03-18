From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pcp:_init_at_7.1.1-unstable-2026-03-01,_nixos/p?= =?utf-8?q?cp:_init_module,_nixos=E2=80=A6?=
Date: Wed, 18 Mar 2026 14:14:01 +0000
Message-ID: <495646.rc2953743173@nixpkgs.nixlore.dev>
In-Reply-To: <495646.patch.c6b29bed121e@nixpkgs.nixlore.dev>
References: <495646@nixpkgs.nixlore.dev> <495646.patch.c6b29bed121e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495646#discussion_r2953743173
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcp/package.nix b/pkgs/by-name/pc/pcp/package.nix
> @@ -0,0 +1,323 @@
> [...]
> +      else
> +        [
> +          "--with-pmdabcc=no"
> +          "--with-pmdabpf=no"
> +          "--with-pmdabpftrace=no"
> +        ]
> +    )
> +    (if stdenv.hostPlatform.isLinux then [ "--with-devmapper=yes" ] else [ "--with-devmapper=no" ])

This is a non-blocking change: This could be combined with line 142 to further clean the code up.
