From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Sun, 21 Sep 2025 23:03:45 +0000
Message-ID: <443828.rc2366431990@nixpkgs.nixlore.dev>
In-Reply-To: <443828.rc2366424089@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.rc2366424089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2366431990
X-GitHub-Login: redianthus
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

Fixed by using it a second time. :)
