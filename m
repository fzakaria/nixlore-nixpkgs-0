From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: init at 0.1.0
Date: Sat, 29 Nov 2025 18:22:52 +0000
Message-ID: <464310.rc2573128967@nixpkgs.nixlore.dev>
In-Reply-To: <464310.rc2573122394@nixpkgs.nixlore.dev>
References: <464310@nixpkgs.nixlore.dev> <464310.rc2573122394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464310#discussion_r2573128967
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # git tag -d v0.1.0
> +    # git tag -a v0.1.0 -m "Release v0.1.0 - Initial nixpkgs submission"
> +    # git push origin --delete v0.1.0
> +    # git push origin v0.1.0
> +    # https://github.com/douzebis/yb/releases/new
> +    # To be calculated with:
> +    # nix-prefetch-url --unpack https://github.com/douzebis/yb/archive/v0.1.0.tar.gz
> +    # Then: nix hash to-sri --type sha256 ...

Thank you for the review @pinpox, I'll remove it.
