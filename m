From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 10:50:47 +0000
Message-ID: <569784.rc4183163571@nixpkgs.nixlore.dev>
In-Reply-To: <569784.r5413314786@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.r5413314786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183163571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headroom-ai/default.nix b/pkgs/development/python-modules/headroom-ai/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +          preserve_sandbox_proxy_env = str(request.node.path).endswith(sandbox_proxy_tests)
> +          for key in list(os.environ):
> +              if key.startswith("HEADROOM_") and not (
> +                  preserve_sandbox_proxy_env
> +                  and key in {"HEADROOM_ALLOWED_BASE_URLS", "HEADROOM_SKIP_UPSTREAM_CHECK"}
> +              ):
> +      '
> +    ''}

Please use a patch file for this instead
