From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hindsight-api-slim: init at 1.1.0
Date: Sat, 24 Oct 2026 03:09:57 +0000
Message-ID: <570629.rc4365784246@nixpkgs.nixlore.dev>
In-Reply-To: <570629.patch.754844eb5b5a@nixpkgs.nixlore.dev>
References: <570629@nixpkgs.nixlore.dev> <570629.patch.754844eb5b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570629#discussion_r4365784246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    # Not packaged in nixpkgs, and only used by the optional Copilot LLM
> +    # provider (whose CLI, github-copilot-cli, is unfree).
> +    "github-copilot-sdk"
> +  ];
> +
> +  # Upstream floors/caps differ from nixpkgs; builds and runs fine regardless.
> +  # opentelemetry-*, regex: floors track upstream crash fixes; nixpkgs lags
> +  # greenlet: <3.4.0 cap is for PyPI arm64 wheels; irrelevant to source builds

```suggestion
```
no one is going to maintain that over time
