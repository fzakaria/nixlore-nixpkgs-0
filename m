From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: migrate to by-name
Date: Sat, 09 Aug 2025 03:23:09 +0000
Message-ID: <432006.rc2264345920@nixpkgs.nixlore.dev>
In-Reply-To: <432006.patch.19931713bb99@nixpkgs.nixlore.dev>
References: <432006@nixpkgs.nixlore.dev> <432006.patch.19931713bb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432006#discussion_r2264345920
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
> @@ -71,41 +67,45 @@ let
> [...]
>    };
>  
>  in
> -buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "openwebrx";
>    version = "1.2.2";
>    format = "setuptools";

Maybe a good time to change this to `pyproject = true`
