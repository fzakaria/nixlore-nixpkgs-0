From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hypothesis_6_136: init
Date: Thu, 08 Jan 2026 09:36:49 +0000
Message-ID: <477992.rc2671620873@nixpkgs.nixlore.dev>
In-Reply-To: <477992.patch.d8bdb42380e1@nixpkgs.nixlore.dev>
References: <477992@nixpkgs.nixlore.dev> <477992.patch.d8bdb42380e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477992#discussion_r2671620873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7133,6 +7133,15 @@ self: super: with self; {
>  
>    hypothesis-auto = callPackage ../development/python-modules/hypothesis-auto { };
>  
> +  hypothesis_6_136 = hypothesis.overrideAttrs (old: {

Don't use `overrideAttrs` (and also not `overridePythonAttrs`).
