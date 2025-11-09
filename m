From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-lsp: init at 0.2.1
Date: Sun, 09 Nov 2025 14:14:14 +0000
Message-ID: <457061.rc2508082528@nixpkgs.nixlore.dev>
In-Reply-To: <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
References: <457061@nixpkgs.nixlore.dev> <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457061#discussion_r2508082528
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit-lsp/package.nix b/pkgs/by-name/co/commit-lsp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = {
> +    description = "LSP Server for providing linting and autocompletion inside of git commit messages";
> +    homepage = "https://github.com/texel-sensei/commit-lsp";
> +    changelog = "https://github.com/texel-sensei/commit-lsp/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ kpbaks ];
> +    mainProgram = "commit-lsp";
> +    platforms = with lib.platforms; unix;

```suggestion
    platforms = lib.platforms.unix;
```

Now, we can omit `with` here.
