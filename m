From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.109.2 -> 1.111.0
Date: Mon, 15 Sep 2025 15:43:42 +0000
Message-ID: <443171.rc2349421958@nixpkgs.nixlore.dev>
In-Reply-To: <443171.patch.fe9b65772959@nixpkgs.nixlore.dev>
References: <443171@nixpkgs.nixlore.dev> <443171.patch.fe9b65772959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443171#discussion_r2349421958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,19 +17,19 @@
> [...]
>      tag = "n8n@${finalAttrs.version}";
> -    hash = "sha256-A5zrUZnKFb0FokG2Yy8jyb9nldOAEh4PZIEESMSqGco=";
> +    hash = "sha256-Ot7z6ZGOUeezp4r8mbGIhkvtkyigma1nLfVydZTVoMg=";
>    };
>  
>    pnpmDeps = pnpm_10.fetchDeps {
>      inherit (finalAttrs) pname version src;
>      fetcherVersion = 1;

Would be nice to switch to
```suggestion
    fetcherVersion = 2;
```
