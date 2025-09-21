From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 22:39:30 +0000
Message-ID: <443828.rc2366424089@nixpkgs.nixlore.dev>
In-Reply-To: <443828.r3250188762@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.r3250188762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2366424089
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  cargoBuildFlags = [
> +    "--bin"
> +    "mdbook-tabs"
> +  ];
> +
> +  meta = with lib; {

It's probably not worth using `with` here since you're only using it once but I don't think it's that important.
