From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-simple-blog: fix build
Date: Mon, 23 Mar 2026 09:14:18 +0000
Message-ID: <501425.rc2973766997@nixpkgs.nixlore.dev>
In-Reply-To: <501425.rc2973685268@nixpkgs.nixlore.dev>
References: <501425@nixpkgs.nixlore.dev> <501425.rc2973685268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501425#discussion_r2973766997
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -17,14 +19,16 @@ buildPythonPackage rec {
>      hash = "sha256-1RzorEsGXA8mRzMSS9S5vbPqJXK0vPMlRixo+Yrq27U=";
>    };

Has `poetry-core` recently become the superset of `setuptools`? 
If so -> Why do we use `Setuptools`, if it can be replaced with `poetry-core`? 
I'm heavily confused.
