From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 21:07:28 +0000
Message-ID: <532125.rc3424039931@nixpkgs.nixlore.dev>
In-Reply-To: <532125.rc3420251570@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.rc3420251570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3424039931
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -74,8 +74,6 @@
>  /pkgs/build-support/bintools-wrapper             @Ericson2314
>  /pkgs/build-support/setup-hooks                  @Ericson2314
>  /pkgs/build-support/setup-hooks/arrayUtilities   @ConnorBaker
> -/pkgs/build-support/setup-hooks/auto-patchelf.sh @layus
> -/pkgs/by-name/au/auto-patchelf                   @layus

I am on the CI team. It won't be needed later; adding you as a maintainer (with the packages in pkgs/by-name) will have the same effect.
