From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 10:48:05 +0000
Message-ID: <459230.rc2652735326@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2650975400@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2650975400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2652735326
X-GitHub-Login: gepbird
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

I can't find it explicitly documented, not sure if it has technical reasons. It's at least a style preference.
I've found many instances in the `pkgs` directory that use this pattern, feel free to disregard this comment.
