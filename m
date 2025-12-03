From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Wed, 03 Dec 2025 19:37:42 +0000
Message-ID: <465158.rc2586374798@nixpkgs.nixlore.dev>
In-Reply-To: <465158.rc2579150455@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev> <465158.rc2579150455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#discussion_r2586374798
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
> @@ -59,7 +57,7 @@ buildDotnetModule rec {
>        stasjok
>        plusgut
>      ];
> -    platforms = dotnet-sdk.meta.platforms;
> -    mainProgram = "marksman";
> +    platforms = finalAttrs.dotnet-sdk.meta.platforms;
> +    mainProgram = finalAttrs.pname;

ok, I wasn't sure what to make overridable and what not
