From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stakk: init at 1.17.1
Date: Mon, 18 May 2026 04:11:51 +0000
Message-ID: <520225.rc3256299176@nixpkgs.nixlore.dev>
In-Reply-To: <520225.patch.c37a44015146@nixpkgs.nixlore.dev>
References: <520225@nixpkgs.nixlore.dev> <520225.patch.c37a44015146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520225#discussion_r3256299176
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  useNextest = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Bridge Jujutsu (jj) bookmarks to GitHub stacked pull requests";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

The original repo description on github is "A CLI tool that bridges Jujutsu (jj) bookmarks to GitHub stacked pull requests", which doesn't follow convention in a few ways, so I ended up rewording it a bit.
