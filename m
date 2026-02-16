From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.2.1 -> 1.2.5
Date: Mon, 16 Feb 2026 16:06:44 +0000
Message-ID: <490964.rc2813143495@nixpkgs.nixlore.dev>
In-Reply-To: <490964.rc2813039076@nixpkgs.nixlore.dev>
References: <490964@nixpkgs.nixlore.dev> <490964.rc2813039076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490964#discussion_r2813143495
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -70,9 +70,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>      outputHash =
>        if stdenvNoCC.hostPlatform.isDarwin then
> -        "sha256-2zl08cUvIGwK843o+7NcPBOscoSasXzYNLy30htgvYE="
> +        "sha256-hK7ad7tG60K0VARAlZJsSxKjiHU78XQYl/tbIReBusc="
>        else
> -        "sha256-2zl08cUvIGwK843o+7NcPBOscoSasXzYNLy30htgvYE=";
> +        "sha256-hK7ad7tG60K0VARAlZJsSxKjiHU78XQYl/tbIReBusc=";

That makes sense to do, done
