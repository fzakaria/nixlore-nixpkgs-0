From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 12:13:24 +0000
Message-ID: <488014.rc2782301226@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2778736508@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2778736508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2782301226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -13,6 +13,17 @@ let
>      config.allowAliases = false;
>    };
>  
> +  nixpkgsRoot = toString ../.. + "/";

Ahh yes, I moved this part of the code last minute and didn't retest, fixed now!
