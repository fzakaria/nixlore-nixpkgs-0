From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 00:13:59 +0000
Message-ID: <517473.rc3253772302@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251840500@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251840500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3253772302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  src = src + "/src-ui";
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit pnpm;
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 3;
> +    hash = "sha256-HO+IDNB3NXWgvV0cvZ5zx46JuXv6Tgroz+YfVump5MA=";

Hmmm 🤔 , than we do that. I kinda remember now that the update script was not fully working. Than that's a good change, thanks!
