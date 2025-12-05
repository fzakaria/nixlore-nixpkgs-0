From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budget-tracker-tui: init at v1.2.0
Date: Fri, 05 Dec 2025 01:45:21 +0000
Message-ID: <466690.rc2591130521@nixpkgs.nixlore.dev>
In-Reply-To: <466690.patch.7ca232b1fad5@nixpkgs.nixlore.dev>
References: <466690@nixpkgs.nixlore.dev> <466690.patch.7ca232b1fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466690#discussion_r2591130521
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-KCF53rA8ij3/jo1pjvqA5p5hSgl2miqeI8X7wkkOaHk=";
> +  };
> +  cargoHash = "sha256-2cDXd827wZC4FT0FhGuMtHXJgMY/bHj5NDU71Zro+vs=";
> +
> +  meta = {
> +    homepage = "https://github.com/Feromond/budget_tracker_tui";
> +    description = " A simple TUI budget tracker app built in rust. Designed to track income and expenses and help visualize and gather basic insights from your transactions. ";

Please align the description with the requirements detailed in the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes). You can use `meta.longDescription` if a more detailed description is warranted.

> meta.description must:
> 
>     - Be short, just one sentence.
>     - Be capitalized.
>     - Not start with the definite or an indefinite article.
>     - Not start with the package name.
>     - More generally, it should not refer to the package name.
>     - Not end with a period (or any punctuation for that matter).
>     - Provide factual information.
>     - Avoid subjective language.
