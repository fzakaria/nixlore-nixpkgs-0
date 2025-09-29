From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 13:38:57 +0000
Message-ID: <443738.rc2388021943@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.6e101e57444e@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.6e101e57444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2388021943
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcpdirect/package.nix b/pkgs/by-name/tc/tcpdirect/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      build/bin/zf_internal/shared/* \
> +      build/bin/zf_apps/shared/* \
> +      build/bin/zf_stackdump \
> +      build/bin/trade_sim/shared/* \
> +      $out/bin
> +
> +    cp -dv build/lib/libonload_zf.so* $lib/lib
> +    cp -dv build/lib/libonload_zf_static.a $dev/lib

Same here, why not `$lib`?
