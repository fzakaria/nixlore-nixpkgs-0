From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maia3: init at 0.1.0-unstable-2026-05-25
Date: Sun, 26 Jul 2026 23:36:59 +0000
Message-ID: <545823.rc3653700147@nixpkgs.nixlore.dev>
In-Reply-To: <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev> <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823#discussion_r3653700147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "maia3";
> +    rev = "1e13597c42d4858b7cfd7cfdae01e297263364b2";
> +    hash = "sha256-gDgZTetHVB+KVKNJvAdcgjfvUBNwvWbDra1D8gQDvw8=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];

```suggestion
```
That is included per default
