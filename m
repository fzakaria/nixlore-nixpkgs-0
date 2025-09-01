From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python31{2,3}Packages.localstack-ext: fix build error
Date: Mon, 01 Sep 2025 23:35:20 +0000
Message-ID: <439107.rc2314657962@nixpkgs.nixlore.dev>
In-Reply-To: <439107.rc2314155734@nixpkgs.nixlore.dev>
References: <439107@nixpkgs.nixlore.dev> <439107.rc2314155734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439107#discussion_r2314657962
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
> @@ -52,6 +53,7 @@ buildPythonPackage rec {
>      requests
>      tabulate
>      python-dateutil
> +    pyjwt

The entire list.
