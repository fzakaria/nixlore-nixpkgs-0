From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Wed, 20 May 2026 09:36:53 +0000
Message-ID: <522168.rc3272809974@nixpkgs.nixlore.dev>
In-Reply-To: <522168.rc3272775618@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev> <522168.rc3272775618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#discussion_r3272809974
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10509,8 +10509,11 @@ with pkgs;
>    vscodium-fhs = vscodium.fhs;
>    vscodium-fhsWithPackages = vscodium.fhsWithPackages;
>  
> -  antigravity-fhs = antigravity.fhs;
> -  antigravity-fhsWithPackages = antigravity.fhsWithPackages;
> +  antigravity-ide-fhs = antigravity-ide.fhs.overrideAttrs (_: {
> +    strictDeps = true;
> +    __structuredAttrs = true;

This was failing: https://github.com/NixOS/nixpkgs/actions/runs/26149017700/job/76911501762?pr=522168
