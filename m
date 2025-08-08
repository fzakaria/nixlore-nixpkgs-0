From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Fri, 08 Aug 2025 18:40:14 +0000
Message-ID: <427318.rc2263763836@nixpkgs.nixlore.dev>
In-Reply-To: <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev> <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#discussion_r2263763836
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lspx/package.nix b/pkgs/by-name/ls/lspx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      --add-flags "run --allow-all $out/lib/main.ts" \
> +      --set DENO_NO_UPDATE_CHECK "1"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Language server multiplexer, supervisor, and interactive shell";

```suggestion
    description = "Language server multiplexer, supervisor, and interactive shell";
```
Not start with the definite or an indefinite article.
