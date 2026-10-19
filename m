From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Mon, 19 Oct 2026 06:22:11 +0000
Message-ID: <575385.rc4310873612@nixpkgs.nixlore.dev>
In-Reply-To: <575385.r5567627524@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.r5567627524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4310873612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/floret/default.nix b/pkgs/development/python-modules/floret/default.nix
> @@ -9,15 +9,16 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "floret";
>    version = "0.10.5";
>    pyproject = true;
> +  _structuredAttrs = true;

Typo!
