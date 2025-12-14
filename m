From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: add types json from pkgs.formats
Date: Sun, 14 Dec 2025 22:14:44 +0000
Message-ID: <470842.rc2617543818@nixpkgs.nixlore.dev>
In-Reply-To: <470842.patch.c988f82f7a5f@nixpkgs.nixlore.dev>
References: <470842@nixpkgs.nixlore.dev> <470842.patch.c988f82f7a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470842#discussion_r2617543818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -72,23 +71,11 @@ let
>    mkStructuredType =
>      {
>        typeName,
> -      nullable ? true,

TOML didn't use this?..

Looks like a mistake was made [here](https://github.com/hsjobeki/nixpkgs/commit/c5cdad7dd4ccc09f3cd42814ec973faa0da2f21a#diff-eb220a9512b9b2ec8b9d3a526386fbc5e6959f17477df260ece781769672e78dR477).
