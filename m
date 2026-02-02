From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Mon, 02 Feb 2026 20:26:58 +0000
Message-ID: <476532.rc2756027312@nixpkgs.nixlore.dev>
In-Reply-To: <476532.rc2755626262@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.rc2755626262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2756027312
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    yarl
> +    httpx
> +  ]
> +  ++ httpx.optional-dependencies.http2;
> +
> +  # Upstream pins `uv_build>=0.8.3,<0.9.0`, but nixpkgs ships `uv-build` 0.9.x.
> +  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
> +  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend

It does not look to be too many comments here. I am new to nixpkgs but if I am supposed to maintain this package I think keeping this kind of doc is useful. Especially for newcomers like me. I don't see the problem of keeping this here
