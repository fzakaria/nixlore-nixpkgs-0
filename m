From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maia3: init at 0.1.0-unstable-2026-05-25
Date: Fri, 21 Aug 2026 20:04:02 +0000
Message-ID: <545823.rc3833307364@nixpkgs.nixlore.dev>
In-Reply-To: <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev> <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823#discussion_r3833307364
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"python-chess"' '"chess"'
> +  '';

```suggestion
  # to be updated and removed when https://github.com/CSSLab/maia3/pull/10 is merged
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail '"python-chess"' '"chess"'
  '';
```
