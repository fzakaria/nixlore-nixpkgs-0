From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 2.0.4 -> 2.2.2
Date: Tue, 10 Mar 2026 00:00:28 +0000
Message-ID: <498027.rc2908565912@nixpkgs.nixlore.dev>
In-Reply-To: <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
References: <498027@nixpkgs.nixlore.dev> <498027.patch.dc846d08f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498027#discussion_r2908565912
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -5,31 +5,31 @@
>    nodejs,
>    fetchNpmDeps,
>    buildPackages,
> -  php84,
> +  php85,

It is not strictly necessary, but perhaps we should do the same as I did in https://github.com/NixOS/nixpkgs/pull/496916 and add `php' ? php85` and use `php'` in the rest of the file, making it easier to update php versions.

Up to you!
