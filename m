From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Sat, 10 Jan 2026 06:57:45 +0000
Message-ID: <448010.rc2678389936@nixpkgs.nixlore.dev>
In-Reply-To: <448010.patch.72419f1e1cb6@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev> <448010.patch.72419f1e1cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#discussion_r2678389936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -88,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
>      postPatch
>      ;
>  
> +  outputs = [
> +    "out"
> +    "pyghidrasrc"
> +  ];
> +

Why do we need an extra output and cannot just use ghidra.src+"Ghidra/Features/PyGhidra/src/main/py" ?
