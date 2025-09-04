From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verve: init at 0.3.2
Date: Thu, 04 Sep 2025 08:02:47 +0000
Message-ID: <439762.rc2321200951@nixpkgs.nixlore.dev>
In-Reply-To: <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
References: <439762@nixpkgs.nixlore.dev> <439762.patch.79756671ee96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439762#discussion_r2321200951
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verve/package.nix b/pkgs/by-name/ve/verve/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = finalAttrs.src + "/yarn.lock";
> +    hash = "sha256-bFTIsQGlYN53/Wnqh5yuFIqAe1XXvNp+Q4BxgoZUvpg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs

btw, do you need explicit Node input? isn't it already in Yarn hooks? (I'm not a JS guy)
