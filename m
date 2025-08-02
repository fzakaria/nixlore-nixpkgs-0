From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Remove extra merge operator in meta
Date: Sat, 02 Aug 2025 15:23:27 +0000
Message-ID: <430132.rc2249283411@nixpkgs.nixlore.dev>
In-Reply-To: <430132.rc2248361700@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev> <430132.rc2248361700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132#discussion_r2249283411
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -26,7 +26,7 @@ let
>      isAttrs
>      isString
>      mapAttrs
> -    filterAttrs
> +    removeAttrs

Will be good to merge once this is removed again as it is unused 😁
