From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolprop: init at 8.1.0
Date: Fri, 02 Oct 2026 19:47:49 +0000
Message-ID: <563143.rc4169242598@nixpkgs.nixlore.dev>
In-Reply-To: <563143.patch.a340f6587b7b@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev> <563143.patch.a340f6587b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143#discussion_r4169242598
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261002194749.e3qyxQIofPfC247izjzWcyxLgZOMAxswRBY9Wbwn-Zg@z>

> diff --git a/pkgs/by-name/co/coolprop/package.nix b/pkgs/by-name/co/coolprop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    "-DCPM_fmt_SOURCE=${fmt.dev}"
> +    "-DCPM_boost_headers_SOURCE=${boost.dev}/include"
> +    "-DCPM_IF97_SOURCE=${if97_src}"
> +    "-DCPM_REFPROP_headers_SOURCE=${refprop_headers_src}"
> +    "-DCPM_multicomplex_SOURCE=${multicomplex_src}"
> +  ];
> +
> +  postInstall = ''

what are you trying to do with the `postInstall`?
