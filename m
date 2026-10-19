From: "Jotham-LEC" <Jotham-LEC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greyline: init at 0.8.8
Date: Mon, 19 Oct 2026 04:26:08 +0000
Message-ID: <571974.rc4310317955@nixpkgs.nixlore.dev>
In-Reply-To: <571974.rc4307381896@nixpkgs.nixlore.dev>
References: <571974@nixpkgs.nixlore.dev> <571974.rc4307381896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571974#discussion_r4310317955
X-GitHub-Login: Jotham-LEC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greyline/package.nix b/pkgs/by-name/gr/greyline/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nodejs,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "greyline";
> +  version = "0.8.8";
> +  pyproject = true;
> +  __structuredAttrs = true;

> This is now on by default in python packages so we can remove this line
Makes sense, changes has been made
