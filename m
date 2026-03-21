From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: explain more accurately passthru.updateScript & r-ryantm
Date: Sat, 21 Mar 2026 23:01:52 +0000
Message-ID: <502056.rc2970481156@nixpkgs.nixlore.dev>
In-Reply-To: <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
References: <502056@nixpkgs.nixlore.dev> <502056.patch.235a7310bacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502056#discussion_r2970481156
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -919,9 +919,7 @@ Nixpkgs periodically tries to update all packages that have a `passthru.updateSc
>  > }
>  > ```
>  >
> -> For simple packages, this is often enough, and will ensure that the package is updated automatically by [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update) when a new version is released.
> -> The [update bot](https://nix-community.org/update-bot) runs periodically to attempt to automatically update packages, and will run `passthru.updateScript` if set.
> -> While not strictly necessary if the project is listed on [Repology](https://repology.org), using `nix-update-script` allows the package to update via many more sources (e.g. GitHub releases).

This is still correct, as far as I know? It’s very useful for packages not on Repology (which I imagine are a lot!).
