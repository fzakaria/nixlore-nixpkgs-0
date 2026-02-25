From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: simplify version definitions
Date: Wed, 25 Feb 2026 10:16:31 +0000
Message-ID: <493765.rc2852108470@nixpkgs.nixlore.dev>
In-Reply-To: <493765.rc2852089469@nixpkgs.nixlore.dev>
References: <493765@nixpkgs.nixlore.dev> <493765.rc2852089469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493765#discussion_r2852108470
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -12,10 +13,76 @@ let
>        withJitSealloc = false; # See https://bugs.php.net/bug.php?id=78927 and https://bugs.php.net/bug.php?id=78630
>      };
>    };
> +
> +  generic =

yeah it's always tricky :smile: I'll try to think about it
