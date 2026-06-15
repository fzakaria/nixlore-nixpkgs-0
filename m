From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbang: migrate to pyproject; use tag and hash
Date: Mon, 15 Jun 2026 17:56:13 +0000
Message-ID: <530369.rc3415491177@nixpkgs.nixlore.dev>
In-Reply-To: <530369.rc3410335788@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev> <530369.rc3410335788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369#discussion_r3415491177
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
> @@ -4,17 +4,19 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "nixbang";
>    version = "0.1.2";
> -  format = "setuptools";
> +  pyproject = true;
>    namePrefix = "";

I removed the namePrefix
