From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 12:01:38 +0000
Message-ID: <437976.rc2309984310@nixpkgs.nixlore.dev>
In-Reply-To: <437976.r3168479041@nixpkgs.nixlore.dev>
References: <437976@nixpkgs.nixlore.dev> <437976.r3168479041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437976#discussion_r2309984310
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  pkgs,

do not use `pkgs` inside a package recipe, just include the necessary packages themselves
