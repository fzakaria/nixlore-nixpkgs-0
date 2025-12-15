From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 22:48:19 +0000
Message-ID: <460078.rc2621108569@nixpkgs.nixlore.dev>
In-Reply-To: <460078.patch.28caee072446@nixpkgs.nixlore.dev>
References: <460078@nixpkgs.nixlore.dev> <460078.patch.28caee072446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460078#discussion_r2621108569
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "LSP and CLI for RON files that provides autocomplete, diagnostics, go to definition, code actions, and hover support based on Rust type annotations";
> +    homepage = "https://github.com/jasonjmcghee/ron-lsp";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kpbaks ];
> +    mainProgram = "ron-lsp";

```suggestion
    mainProgram = "ron-lsp";
    platforms = lib.platforms.unix;
```
