From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documenso: 0.9 -> 1.12.6
Date: Sat, 25 Oct 2025 08:28:28 +0000
Message-ID: <455280.rc2462664205@nixpkgs.nixlore.dev>
In-Reply-To: <455280@nixpkgs.nixlore.dev>
References: <455280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455280#discussion_r2462664205
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/documenso/apps-remix-package.json b/pkgs/by-name/do/documenso/apps-remix-package.json
> @@ -0,0 +1,105 @@
> [...]
> +    "tsx": "^4.19.2",
> +    "typescript": "5.6.2",
> +    "vite": "^6.3.5",
> +    "vite-plugin-babel-macros": "^1.0.6",
> +    "vite-tsconfig-paths": "^5.1.4"
> +  },
> +  "version": "1.12.6"
> +}

There are a couple of mechanisms to not commit the lock, did you try any of them ?

I think thats the only major concern. Without the lockfile this is an abvious merge. But having to commit 35k lines of lockfile is less than odeal.
