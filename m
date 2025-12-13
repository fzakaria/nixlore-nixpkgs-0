From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.instructor: fix derivation
Date: Sat, 13 Dec 2025 13:53:58 +0000
Message-ID: <470431.rc2616321440@nixpkgs.nixlore.dev>
In-Reply-To: <470431.patch.f30c3fb2819d@nixpkgs.nixlore.dev>
References: <470431@nixpkgs.nixlore.dev> <470431.patch.f30c3fb2819d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470431#discussion_r2616321440
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
> @@ -40,7 +40,7 @@ buildPythonPackage rec {
>      owner = "jxnl";
>      repo = "instructor";
>      tag = "v${version}";
> -    hash = "sha256-vknPfRHyLoLo2838p/fbjrqyaBORZzLp9+fN98yVDz0=";
> +    hash = "sha256-VWFrMgfe92bHUK1hueqJLHQ7G7ATCgK7wXr+eqrVWcw=";

Can confirm the hash change
