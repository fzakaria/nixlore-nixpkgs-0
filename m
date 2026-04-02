From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.podcats: fix build failure; adopt
Date: Thu, 02 Apr 2026 17:21:58 +0000
Message-ID: <501694.rc3029327157@nixpkgs.nixlore.dev>
In-Reply-To: <501694.rc2971517400@nixpkgs.nixlore.dev>
References: <501694@nixpkgs.nixlore.dev> <501694.rc2971517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501694#discussion_r3029327157
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
> @@ -1,40 +1,38 @@
> [...]
> -
>    build-system = [ setuptools ];
>  
>    dependencies = [
>      flask
> +    humanize
>      mutagen
>    ];

Ohh. Thanks for the clarification, done!
