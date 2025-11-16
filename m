From: "quarterstar" <quarterstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sun, 16 Nov 2025 12:23:31 +0000
Message-ID: <462071.rc2531921237@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2531921237
X-GitHub-Login: quarterstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Handy, infinite, brainstorming tool";
> +    homepage = "https://github.com/Prayag2/drawy";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ yiyu ];

I would like to be a maintainer as well for this package, if possible:
```nix
    maintainers = with lib.maintainers; [ yiyu quarterstar ];
```
