From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: update homepage
Date: Thu, 09 Jul 2026 15:11:36 +0000
Message-ID: <538881.rc3552711455@nixpkgs.nixlore.dev>
In-Reply-To: <538881.rc3552707048@nixpkgs.nixlore.dev>
References: <538881@nixpkgs.nixlore.dev> <538881.rc3552707048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538881#discussion_r3552711455
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -95,8 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  # 8 / 85 tests are failing, I do not know why, while regular usage shows no issues.
> -  doCheck = false;
> +  checkPhase = ''

you likely have to set `doCheck=true` as well
