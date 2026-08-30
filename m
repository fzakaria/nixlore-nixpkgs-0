From: "onatustun" <onatustun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Sun, 30 Aug 2026 14:37:06 +0000
Message-ID: <552387.rc3889648003@nixpkgs.nixlore.dev>
In-Reply-To: <552387.rc3858273984@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.rc3858273984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r3889648003
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -36,87 +43,91 @@ let
> [...]
>      runHook postInstall
>    '';
>  
> +  passthru = {
> +    inherit (finalAttrs) frontend;
> +
> +    # https://github.com/maziggy/bambuddy/blob/main/requirements.txt
> +    pythonPackageNames = [

Im using mkDerivation and not buildPythonApplication so I don't think I can use dependencies
