From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: 2021-03-31 -> 0.6.5-unstable-2021-03-31
Date: Tue, 02 Sep 2025 13:56:24 +0000
Message-ID: <432496.rc2316178742@nixpkgs.nixlore.dev>
In-Reply-To: <432496.rc2265310011@nixpkgs.nixlore.dev>
References: <432496@nixpkgs.nixlore.dev> <432496.rc2265310011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432496#discussion_r2316178742
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashplotlib/package.nix b/pkgs/by-name/ba/bashplotlib/package.nix
> @@ -1,19 +1,17 @@
> [...]
> +  fetchPypi,
>  }:
>  
> -python3Packages.buildPythonApplication {
> +python3Packages.buildPythonApplication rec {
>    pname = "bashplotlib";
> -  version = "2021-03-31";
> +  version = "0.6.5";

Done
