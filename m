From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: 2.14.0 -> 2.14.1
Date: Mon, 24 Nov 2025 10:17:50 +0000
Message-ID: <464029.rc2555609085@nixpkgs.nixlore.dev>
In-Reply-To: <464029.patch.a4616b0eab93@nixpkgs.nixlore.dev>
References: <464029@nixpkgs.nixlore.dev> <464029.patch.a4616b0eab93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464029#discussion_r2555609085
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -61,6 +61,7 @@ python3Packages.buildPythonPackage rec {
>      homepage = "https://github.com/JonathonReinhart/scuba";
>      changelog = "https://github.com/JonathonReinhart/scuba/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Why is there no explanation in the commit message or PR description for this change? Was darwin support never a thing? Did this just change now? Are you just working around the fact that you can't test it on darwin, built it should actually work there?
