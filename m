From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 27 Feb 2026 12:18:22 +0000
Message-ID: <491086.rc2864072031@nixpkgs.nixlore.dev>
In-Reply-To: <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.patch.888f99c271da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2864072031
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

```suggestion
```

Non-blocking: This would be nice for one less need for a function. NOTE: you need to apply suggestion below first.
