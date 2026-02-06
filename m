From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Fri, 06 Feb 2026 15:11:34 +0000
Message-ID: <487046.rc2774640426@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc2771770452@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc2771770452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2774640426
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -115,16 +117,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -
> -    pnpm build-tracker
> -    pnpm build-app
> -
> -    runHook postBuild
> -  '';
> +  env.SKIP_DB_CHECK = 1;
> +  env.VERCEL = 1;

Ok!
