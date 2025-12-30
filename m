From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 10:20:42 +0000
Message-ID: <459230.rc2652689687@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650975400@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650975400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2652689687
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/package.nix b/pkgs/by-name/ta/tableplus/package.nix
> @@ -1,38 +1,11 @@
>  {
> -  lib,
> -  fetchurl,
> -  _7zz,
> +  pkgs,

Sure. Is this just a style preference or is there a reason for this?
