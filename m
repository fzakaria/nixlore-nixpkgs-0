From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Mon, 02 Feb 2026 18:09:48 +0000
Message-ID: <476518.rc2755627079@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2755627079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pyjwt
> +  ]
> +  ++ httpx.optional-dependencies.http2
> +  ++ pyjwt.optional-dependencies.crypto;
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3,<0.10.0'

```suggestion
      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
```
