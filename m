From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 19:01:58 +0000
Message-ID: <528448.rc3364773467@nixpkgs.nixlore.dev>
In-Reply-To: <528448.r4438879735@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.r4438879735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364773467
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -86,6 +86,23 @@
> [...]
> +    "https://mirrors.nju.edu.cn/gnu-alpha/"
> +    "https://mirror.marwan.ma/gnualpha/"
> +    "https://gnu.c3sl.ufpr.br/alpha/"
> +
> +    # This one is the master repository, and thus it's always up-to-date
> +    "https://alpha.gnu.org/gnu/"
> +  ];
> +

This diff is not needed and should be deleted.
