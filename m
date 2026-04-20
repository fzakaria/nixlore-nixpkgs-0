From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Mon, 20 Apr 2026 06:29:49 +0000
Message-ID: <502056.rc3108672701@nixpkgs.nixlore.dev>
In-Reply-To: <502056.rc3107546564@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.rc3107546564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r3108672701
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -919,9 +919,10 @@ Nixpkgs periodically tries to update all packages that have a `passthru.updateSc
> [...]
>  > ```
>  >
> -> For simple packages, this is often enough, and will ensure that the package is updated automatically by [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) when a new version is released.
> -> The [update bot](https://nix-community.org/update-bot) runs periodically to attempt to automatically update packages, and will run `passthru.updateScript` if set.
> -> While not strictly necessary if the project is listed on [Repology](https://repology.org), using `nix-update-script` allows the package to update via many more sources (e.g. GitHub releases).
> +> This can be useful for cases such as:
> +>
> +>  - A `nix-update` CLI flag like `--version branch` or --version-regex` are needed to make the update work.

Thanks, fixed!
