From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: 4.2.0 -> 4.3.0, fix build, move icon to spec-compliant location
Date: Mon, 06 Apr 2026 02:58:23 +0000
Message-ID: <498408.rc3037760546@nixpkgs.nixlore.dev>
In-Reply-To: <498408.patch.c5ee05029bcc@nixpkgs.nixlore.dev>
References: <498408@nixpkgs.nixlore.dev> <498408.patch.c5ee05029bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498408#discussion_r3037760546
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -53,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace xephem.c splash.c --replace-fail '/etc/XEphem' '${placeholder "out"}/etc/XEphem'
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
> +

```suggestion

  enableParallelBuilding = true;

```
