From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: add types json from pkgs.formats
Date: Tue, 16 Dec 2025 09:58:55 +0000
Message-ID: <470842.rc2622596773@nixpkgs.nixlore.dev>
In-Reply-To: <470842.rc2617543818@nixpkgs.nixlore.dev>
References: <470842@nixpkgs.nixlore.dev> <470842.rc2617543818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470842#discussion_r2622596773
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -72,23 +71,11 @@ let
>    mkStructuredType =
>      {
>        typeName,
> -      nullable ? true,

Okay should i fix this first, then rebase?
