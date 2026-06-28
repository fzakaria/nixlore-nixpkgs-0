From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 18.7.0 -> 20.4.0
Date: Sun, 28 Jun 2026 12:58:44 +0000
Message-ID: <536184.rc3487904684@nixpkgs.nixlore.dev>
In-Reply-To: <536184.patch.0b2b6f19ca96@nixpkgs.nixlore.dev>
References: <536184@nixpkgs.nixlore.dev> <536184.patch.0b2b6f19ca96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536184#discussion_r3487904684
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -64,6 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    yarn build
> +
> +    runHook postBuild
> +  '';

does yarnBuildHook work?
