From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Wed, 07 Jan 2026 00:32:35 +0000
Message-ID: <476981.rc2666694252@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.8e901b246f08@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.8e901b246f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666694252
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymonctl/default.nix b/pkgs/development/python-modules/pymonctl/default.nix
> @@ -10,15 +10,15 @@
> [...]
>    version = "0.92";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "Kalmat";
>      repo = "PyMonCtl";
> -    rev = "refs/tags/v${version}";
> +    rev = "refs/tags/v${finalAttrs.version}";

Same.
