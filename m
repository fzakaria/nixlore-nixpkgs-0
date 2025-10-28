From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Tue, 28 Oct 2025 23:57:07 +0000
Message-ID: <456329.rc2471384244@nixpkgs.nixlore.dev>
In-Reply-To: <456329.rc2470685468@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.rc2470685468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2471384244
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -117,7 +117,6 @@ buildPythonPackage rec {
>      maintainers = with lib.maintainers; [ happysalada ];
>      platforms = [
>        "x86_64-linux"
> -      "x86_64-darwin"

paddlepaddle is not built from source code.
