From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Sun, 20 Jul 2025 19:45:33 +0000
Message-ID: <426115.rc2217934217@nixpkgs.nixlore.dev>
In-Reply-To: <426115.rc2217905901@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev> <426115.rc2217905901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#discussion_r2217934217
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scraparr/package.nix b/pkgs/by-name/sc/scraparr/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    import scraparr.scraparr
> +    EOF
> +
> +    chmod +x $out/bin/scraparr
> +
> +    wrapProgram $out/bin/scraparr \
> +      --prefix PATH : "${lib.makeBinPath dependencies}" \
> +      --prefix PYTHONPATH : "$out/${python3.sitePackages}"

Gotcha. Thanks!
