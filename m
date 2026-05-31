From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sun, 31 May 2026 18:45:12 +0000
Message-ID: <526013.rc3330744413@nixpkgs.nixlore.dev>
In-Reply-To: <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3330744413
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ installFonts ];
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    homepage = "https://www.info.gouv.fr/marque-de-letat/la-typographie";
> +    description = "Marianne is the font to be used in official French State
> +    communication.";

```suggestion
    description = "Font to be used in official French State communication";
```

See the requirements for `meta.description` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.
