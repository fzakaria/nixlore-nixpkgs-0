From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 23:04:22 +0000
Message-ID: <488014.rc2784963036@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.3dc5545d5178@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.3dc5545d5178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784963036
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -13,7 +13,7 @@ let
>  in
>  {
>  
> -  meta.maintainers = [ "thevar1able" ];
> +  meta.maintainers = with lib.maintainers; [ thevar1able ];

@thevar1able note fix here
