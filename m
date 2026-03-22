From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Sun, 22 Mar 2026 18:01:39 +0000
Message-ID: <496916.rc2971851640@nixpkgs.nixlore.dev>
In-Reply-To: <496916.rc2971845159@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev> <496916.rc2971845159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#discussion_r2971851640
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -5,44 +5,45 @@
> [...]
>    fetchNpmDeps,
>    buildPackages,
> -  php84,
> +  php85,
>    nixosTests,
>    nix-update-script,
>    dataDir ? "/var/lib/firefly-iii",
> +  php' ? php85,

Seems like we've gone full circle. In the discussion above we decided to go from `let in` to `php'` in the inputs. Do you think it is preferred to have `let in` instead?
