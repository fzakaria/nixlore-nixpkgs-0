From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: follow some GitHub redirects for `fetchFromGitHub`
Date: Sat, 30 May 2026 17:19:42 +0000
Message-ID: <526007.rc3329060710@nixpkgs.nixlore.dev>
In-Reply-To: <526007.patch.fb0d1a7cd306@nixpkgs.nixlore.dev>
References: <526007@nixpkgs.nixlore.dev> <526007.patch.fb0d1a7cd306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526007#discussion_r3329060710
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
> @@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    src = fetchFromGitHub {
>      owner = "siddhantgoel";
> -    repo = "beancount-ing-diba";
> +    repo = "beancount-ing";

The package name should also probably be changed.
