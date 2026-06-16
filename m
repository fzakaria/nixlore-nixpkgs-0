From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: move some hooks to pkgs/by-name
Date: Tue, 16 Jun 2026 20:37:07 +0000
Message-ID: <532125.rc3423878319@nixpkgs.nixlore.dev>
In-Reply-To: <532125.rc3420251570@nixpkgs.nixlore.dev>
References: <532125@nixpkgs.nixlore.dev> <532125.rc3420251570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532125#discussion_r3423878319
X-GitHub-Login: layus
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

Yes and no. First why remove it just because it is not needed. It may be needed later. Also, if it is not broken, do not change it, and you are changing it.
autopatchelf is not just a package, it's a mass rebuild bomb.
So keep it, it gives a clear indication that these paths are not normal paths, they are worth being "owned"
