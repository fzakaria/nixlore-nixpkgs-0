From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Tue, 03 Nov 2026 15:26:45 +0000
Message-ID: <579319.rc4456739955@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4419540822@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4419540822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4456739955
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  versionCheckHook,
> +
> +  foundationdb,
> +  stalwart-migrate,
> +  cacert,
> +
> +  withFoundationDb ? false,
> +  withEnterprise ? true,

will follow feedback here, reduced to 2 variants to keep consistent with how `stalwart` is packaged here:

`stalwart-migrate` and `stalwart-migrate-enterprise`
