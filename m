From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Tue, 20 Oct 2026 23:14:15 +0000
Message-ID: <559642.rc4331328403@nixpkgs.nixlore.dev>
In-Reply-To: <559642.rc3979315859@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.rc3979315859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4331328403
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -43,6 +67,21 @@ in
>        default = null;
>        type = lib.types.nullOr lib.types.str;
>      };
> +
> +    cleanupInterval = lib.mkOption {

Note that as of today, the `expiration` feature has been stabilized (along with `preview`), so this should be no longer a problem.
