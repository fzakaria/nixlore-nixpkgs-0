From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: 2.14.0 -> 2.14.1
Date: Mon, 24 Nov 2025 14:26:51 +0000
Message-ID: <464029.rc2556516339@nixpkgs.nixlore.dev>
In-Reply-To: <464029.rc2555609085@nixpkgs.nixlore.dev>
References: <464029@nixpkgs.nixlore.dev> <464029.rc2555609085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464029#discussion_r2556516339
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -61,6 +61,7 @@ python3Packages.buildPythonPackage rec {
>      homepage = "https://github.com/JonathonReinhart/scuba";
>      changelog = "https://github.com/JonathonReinhart/scuba/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Upstream never fully supported Darwin or any other platform except for Linux. https://github.com/NixOS/nixpkgs/pull/429925 mentions that this version fails to build for Darwin. Until upstream patches anything, the package is marked for Linux only.
