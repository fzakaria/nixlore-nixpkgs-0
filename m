From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: add types json from pkgs.formats
Date: Wed, 24 Dec 2025 10:40:11 +0000
Message-ID: <470842.rc2645393839@nixpkgs.nixlore.dev>
In-Reply-To: <470842.rc2617543818@nixpkgs.nixlore.dev>
References: <470842@nixpkgs.nixlore.dev> <470842.rc2617543818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470842#discussion_r2645393839
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -72,23 +71,11 @@ let
>    mkStructuredType =
>      {
>        typeName,
> -      nullable ? true,

waiting for the rebase with https://github.com/NixOS/nixpkgs/pull/471967
