From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Sun, 18 Jan 2026 19:42:35 +0000
Message-ID: <476532.rc2702673700@nixpkgs.nixlore.dev>
In-Reply-To: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2702673700
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3,<0.10.0'
> +  '';
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pyjwt
> +    pytest-cov


```suggestion
```

Not needed, as we don't measure code coverage in `checkPhase`.
