From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 14:15:11 +0000
Message-ID: <435514.rc2291211546@nixpkgs.nixlore.dev>
In-Reply-To: <435514.rc2291068936@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.rc2291068936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291211546
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
> @@ -474,7 +474,7 @@ in
>  let
>    fwdir = symlinkJoin {
>      name = "esci-firmware-dir";
> -    paths = lib.mapAttrsToList (name: value: value + /share/esci) plugins;
> +    paths = lib.mapAttrsToList (name: value: value + "/share/esci") plugins;

Sorry, how does it trigger? The absolute path to string conversion LGTM.
