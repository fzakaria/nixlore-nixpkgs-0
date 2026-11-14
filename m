From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Sat, 14 Nov 2026 11:07:20 +0000
Message-ID: <544039.rc4573238685@nixpkgs.nixlore.dev>
In-Reply-To: <544039.rc4566893034@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.rc4566893034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r4573238685
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      cacert
> +    ];
> +
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
> +    env = {
> +      GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +      NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +    };

Thx!
