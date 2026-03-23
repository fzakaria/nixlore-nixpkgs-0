From: "stacksparrow4" <stacksparrow4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 09:14:37 +0000
Message-ID: <502043.rc2973768529@nixpkgs.nixlore.dev>
In-Reply-To: <502043.rc2973195377@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.rc2973195377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2973768529
X-GitHub-Login: stacksparrow4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pycryptodomex
> +    requests
> +    ratelimit
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 jwt_tool.py $out/bin/jwt_tool

Thanks, I have removed `-m 755`. I have kept it as `$out/bin/jwt_tool` for now though as otherwise it will create `jwt_tool.py` instead of `jwt_tool` on my machine.
