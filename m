From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 12.0
Date: Wed, 14 Jan 2026 13:44:45 +0000
Message-ID: <448010.rc2690483923@nixpkgs.nixlore.dev>
In-Reply-To: <448010.rc2678389936@nixpkgs.nixlore.dev>
References: <448010@nixpkgs.nixlore.dev> <448010.rc2678389936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448010#discussion_r2690483923
X-GitHub-Login: vlaci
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

Implemented your proposal as I have no strong preference for the former.
