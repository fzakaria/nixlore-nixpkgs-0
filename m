From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burn-central-cli: init at 0.4.0
Date: Wed, 18 Mar 2026 21:46:56 +0000
Message-ID: <498738.rc2956428094@nixpkgs.nixlore.dev>
In-Reply-To: <498738.patch.524ca256cfa8@nixpkgs.nixlore.dev>
References: <498738@nixpkgs.nixlore.dev> <498738.patch.524ca256cfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498738#discussion_r2956428094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burn-central-cli/package.nix b/pkgs/by-name/bu/burn-central-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    # Pulled in by flate2
> +    # zlib-sys would build this from source if not specified here,
> +    # so removing this would not break the build but it would slow it down

```suggestion
```
