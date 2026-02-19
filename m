From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Thu, 19 Feb 2026 20:27:01 +0000
Message-ID: <486412.rc2830004412@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2829982789@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2829982789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2830004412
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  env = {
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      sourceRoot = "${finalAttrs.src.name}/frontend";
> +      hash = "sha256-ZynX6SCeUG1g1y2iLfJnEncYCiAAqWH2H8G6WD6RSzw=";
> +      pnpm = pnpm_10;
> +      fetcherVersion = 1;

Yes. And the final hash is `sha256-lCICxo8oVkbvmcMGO1UxVhXR5SGXnf+ZHghOldMLhT4=`
