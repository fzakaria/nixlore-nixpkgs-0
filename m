From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budget-tracker-tui: init at v1.2.0
Date: Fri, 05 Dec 2025 01:51:17 +0000
Message-ID: <466690.rc2591144963@nixpkgs.nixlore.dev>
In-Reply-To: <466690.patch.7ca232b1fad5@nixpkgs.nixlore.dev>
References: <466690@nixpkgs.nixlore.dev> <466690.patch.7ca232b1fad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466690#discussion_r2591144963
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

Adding `meta.changelog` would be a good addition.
```suggestion
    changelog = "https://github.com/Feromond/budget_tracker_tui/releases/tag/v${finalAttrs.version}";
    description = " A simple TUI budget tracker app built in rust. Designed to track income and expenses and help visualize and gather basic insights from your transactions. ";
```
