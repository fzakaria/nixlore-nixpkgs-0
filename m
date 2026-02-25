From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: simplify version definitions
Date: Wed, 25 Feb 2026 10:12:59 +0000
Message-ID: <493765.rc2852089469@nixpkgs.nixlore.dev>
In-Reply-To: <493765.patch.303884b3cbcf@nixpkgs.nixlore.dev>
References: <493765@nixpkgs.nixlore.dev> <493765.patch.303884b3cbcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493765#discussion_r2852089469
X-GitHub-Login: drupol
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

Perhaps we should give a more meaningful name to this ?
