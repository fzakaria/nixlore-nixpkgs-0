From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 12:00:11 +0000
Message-ID: <532125.rc3420504323@nixpkgs.nixlore.dev>
In-Reply-To: <532125.rc3420251570@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.rc3420251570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3420504323
X-GitHub-Login: Scrumplex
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

By being listed as a maintainer you should always get pinged for any PRs affecting either auto-patchelf or autoPatchelfHook. So the entries in `ci/OWNERS` are not necessary after this PR is merged.
