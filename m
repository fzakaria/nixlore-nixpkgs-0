From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extract xiso init
Date: Mon, 30 Mar 2026 16:02:40 +0000
Message-ID: <504292.rc3010748895@nixpkgs.nixlore.dev>
In-Reply-To: <504292.patch.e9ede67aa919@nixpkgs.nixlore.dev>
References: <504292@nixpkgs.nixlore.dev> <504292.patch.e9ede67aa919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504292#discussion_r3010748895
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16592,6 +16584,13 @@
> [...]
>    };
> +  Marker06 = {
> +    email = "linuxenjoyerfi@proton.me";
> +    github = "Marker06";
> +    githubId = 148945811;
> +    name = "Marcus";
> +    matrix = "@marker06:matrix.org";
> +  };

Maintainer entry should be added in a separate commit that _precedes_ newly added content. You shoulda only squash the commits touching `pkgs/by-name/ex/extract-xiso/package.nix`
