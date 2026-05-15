From: "markhakansson" <markhakansson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Fri, 15 May 2026 09:40:20 +0000
Message-ID: <505562.rc3247271307@nixpkgs.nixlore.dev>
In-Reply-To: <505562.rc3207441600@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev> <505562.rc3207441600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#discussion_r3247271307
X-GitHub-Login: markhakansson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-tXzecypo5lck2o7qHkj0YNyMHneR/2wMnFjNHOQJMgw=";
> +  };
> +
> +  cargoHash = "sha256-QyP+Mw/95NvjaAkr5eoeC49nLXCE9/TMPIWahJayqBQ=";
> +  cargoDepsName = finalAttrs.pname;

Okay, I updated the whole file with your suggestions.
