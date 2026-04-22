From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Wed, 22 Apr 2026 09:59:29 +0000
Message-ID: <512253.rc3123113669@nixpkgs.nixlore.dev>
In-Reply-To: <512253.patch.90570dade99f@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev> <512253.patch.90570dade99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#discussion_r3123113669
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -174,4 +174,5 @@ utf8,,,,,,
>  tree-sitter-teal,,,,,,
>  vstruct,,,,,,
>  vusted,,,,,,
> +yalms,,,,,,

As far as I remember, updating a single plugin in luarocks updater is not implemented. And running it for all packages is painfully slow. @NixOS/lua, then how do you properly add lua packages?
