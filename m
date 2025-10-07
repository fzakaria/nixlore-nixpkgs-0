From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferret: init at 0.18.1
Date: Tue, 07 Oct 2025 23:41:46 +0000
Message-ID: <436231.rc2412176030@nixpkgs.nixlore.dev>
In-Reply-To: <436231.patch.763cfd61a9f1@nixpkgs.nixlore.dev>
References: <436231@nixpkgs.nixlore.dev> <436231.patch.763cfd61a9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436231#discussion_r2412176030
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/ferret/package.nix b/pkgs/by-name/fe/ferret/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Declarative web scraping system aiming to simplify data extraction from the web";
> +    homepage = "https://www.montferret.dev/";
> +    downloadPage = "https://github.com/MontFerret/ferret/releases/v${finalAttrs.version}";
> +    changelog = "https://github.com/MontFerret/ferret/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    maintainers = with lib.maintainers; [ kpbaks ];
> +    license = lib.licenses.asl20;
> +    mainProgram = "ferret";
> +  };

`meta.platforms` should be set.

edit: nevermind, `buildGoModule` apparently sets `meta.platforms`. My bad.
