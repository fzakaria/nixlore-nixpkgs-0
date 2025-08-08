From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Fri, 08 Aug 2025 18:48:09 +0000
Message-ID: <425973.rc2263777359@nixpkgs.nixlore.dev>
In-Reply-To: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r2263777359
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v-/v-analyzer/package.nix b/pkgs/by-name/v-/v-analyzer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/bin
> +    cp bin/v-analyzer $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The @vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";

```suggestion
    description = "@vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
```
Not start with the definite or an indefinite article.
