From: "andrewg-xyz" <andrewg-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.92.2 -> 0.98.0
Date: Tue, 19 Aug 2025 22:21:57 +0000
Message-ID: <434824.rc2286459796@nixpkgs.nixlore.dev>
In-Reply-To: <434824.rc2285858655@nixpkgs.nixlore.dev>
References: <434824@nixpkgs.nixlore.dev> <434824.rc2285858655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434824#discussion_r2286459796
X-GitHub-Login: andrewg-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
> @@ -75,7 +75,7 @@ buildGoModule (finalAttrs: {
>      substituteInPlace test/cli/db_providers_test.go \
>        --replace-fail "TestDBProviders" "SkipDBProviders"
>      substituteInPlace grype/presenter/cyclonedx/presenter_test.go \
> -      --replace-fail "TestCycloneDxPresenterDir" "SkipCycloneDxPresenterDir"

🤦 I did not mean to overwrite. Will update.
