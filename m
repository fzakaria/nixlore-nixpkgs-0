From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 06:22:38 +0000
Message-ID: <555427.rc4255371026@nixpkgs.nixlore.dev>
In-Reply-To: <555427.rc4254880845@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev> <555427.rc4254880845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r4255371026
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
> @@ -6,22 +6,20 @@
> [...]
>      mkOption
>      mkPackageOption
>      ;
> -  inherit (lib.types) separatedString;
>  
>    toml = pkgs.formats.toml { };
>  in
>  {

addressed
