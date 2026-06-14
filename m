From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmfdec: init at 0-unstable-2023-04-16
Date: Sun, 14 Jun 2026 11:56:51 +0000
Message-ID: <526453.rc3409491413@nixpkgs.nixlore.dev>
In-Reply-To: <526453.patch.27e1ee92ce0c@nixpkgs.nixlore.dev>
References: <526453@nixpkgs.nixlore.dev> <526453.patch.27e1ee92ce0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526453#discussion_r3409491413
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "bmfdec";
> +    rev = "c7b72f6ece126a8f686d66402009a14cb032a769";
> +    hash = "sha256-6qQS6SpLiRzCt02RyGYZUDjt/CNp8DoCH/RG89GX/dE=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 -t $out/bin bmfdec bmfparse bmf2mof

```suggestion
    install -D -t $out/bin bmfdec bmfparse bmf2mof
```
