From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-simple-blog: fix build
Date: Mon, 23 Mar 2026 08:57:25 +0000
Message-ID: <501425.rc2973685268@nixpkgs.nixlore.dev>
In-Reply-To: <501425.patch.1258e5916dfb@nixpkgs.nixlore.dev>
References: <501425@nixpkgs.nixlore.dev> <501425.patch.1258e5916dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501425#discussion_r2973685268
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -17,14 +19,16 @@ buildPythonPackage rec {
>      hash = "sha256-1RzorEsGXA8mRzMSS9S5vbPqJXK0vPMlRixo+Yrq27U=";
>    };

I doubt that the hash hasn’t changed now that the package has switched from `setuptools` to `poetry-core` as its build system.
