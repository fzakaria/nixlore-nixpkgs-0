From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove shlok
Date: Thu, 04 Jun 2026 14:15:17 +0000
Message-ID: <523732.rc3356632691@nixpkgs.nixlore.dev>
In-Reply-To: <523732.rc3356594073@nixpkgs.nixlore.dev>
References: <523732@nixpkgs.nixlore.dev> <523732.rc3356594073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523732#discussion_r3356632691
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -669605,7 +669605,7 @@ self: {
>        description = "Stream data from archives using the streamly library";
>        license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
>        hydraPlatforms = lib.platforms.none;
> -      maintainers = [ lib.maintainers.shlok ];
> +      maintainers = [ ];

> I would have pushed this change to the PR myself, but the box for "Maintainers are allowed to edit this pull request." is not checked. 🤷

I [can't enable](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork) this since the repo is owned by a GitHub org.
