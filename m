From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.ajt-card-management: init at 25.10.14.0
Date: Tue, 18 Nov 2025 03:49:43 +0000
Message-ID: <459939.rc2536206758@nixpkgs.nixlore.dev>
In-Reply-To: <459939.patch.6369ee705f53@nixpkgs.nixlore.dev>
References: <459939@nixpkgs.nixlore.dev> <459939.patch.6369ee705f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459939#discussion_r2536206758
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
> @@ -2,6 +2,8 @@
>    callPackage,
>  }:
>  {
> +  ajt-card-management = callPackage ./ajt-card-management { };

Needs to be in alphabetical order.
