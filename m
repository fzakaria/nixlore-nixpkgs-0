From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: update lens database
Date: Sun, 24 May 2026 10:56:34 +0000
Message-ID: <523491.rc3294300600@nixpkgs.nixlore.dev>
In-Reply-To: <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
References: <523491@nixpkgs.nixlore.dev> <523491.patch.f652ee501960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523491#discussion_r3294300600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lensfun/package.nix b/pkgs/by-name/le/lensfun/package.nix
> @@ -1,28 +1,56 @@
> [...]
> -    repo = "lensfun";
> -    rev = "a1510e6f33ce9bc8b5056a823c6d5bc6b8cba033";
> -    sha256 = "sha256-qdONyKk873Tq11M33JmznhJMAGd4dqp5KdXdVhfy/Ak=";
> -  };
> +  lensData =
> +    if lensfunDatabases != null then
> +      lensfunDatabases
> +    # fetch a more recent version of the lens database

That comment should be one line down
