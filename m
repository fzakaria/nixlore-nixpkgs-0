From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:39:28 +0000
Message-ID: <491086.rc2864154320@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2864072031@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2864072031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864154320
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.nix b/pkgs/by-name/pa/pana/update.nix
> @@ -0,0 +1,58 @@
> [...]
> +    nix
> +  ];
> +  text = ''
> +    pname="''${UPDATE_NIX_PNAME:-pana}"
> +
> +    get_version() {
> +      nix eval --raw --file . "$pname.version"
> +    }

But personally it's not a requirement, but looking at previous past code. It really doesn't make sense that it's in a function.
