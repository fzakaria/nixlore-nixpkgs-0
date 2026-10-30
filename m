From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 12:30:13 +0000
Message-ID: <579319.rc4423613331@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419550709@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419550709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4423613331
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  env = {
> +    STRESS_SEEDS = 5;
> +  }
> +  // lib.optionalAttrs withFoundationDb {
> +    FDB_CLIENT_LIB_PATH = "${lib.getLib foundationdb}/lib";

I'll try and report back.
