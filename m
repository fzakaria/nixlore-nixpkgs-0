From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Sat, 20 Jun 2026 16:21:12 +0000
Message-ID: <425973.rc3446959719@nixpkgs.nixlore.dev>
In-Reply-To: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r3446959719
X-GitHub-Login: SuperSandro2000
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
> +    description = "@vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";

```suggestion
    description = "vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
```
