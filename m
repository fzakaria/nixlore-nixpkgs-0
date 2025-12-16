From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ron-lsp: init at 0.1.1
Date: Tue, 16 Dec 2025 13:32:06 +0000
Message-ID: <471146.rc2623302063@nixpkgs.nixlore.dev>
In-Reply-To: <471146.patch.92c64b53be58@nixpkgs.nixlore.dev>
References: <471146@nixpkgs.nixlore.dev> <471146.patch.92c64b53be58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471146#discussion_r2623302063
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-eEoxgnfc9s59b0SNozEIj/1wHv+OWDmd4bniBbGsgSQ=";
> +
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A RON, Rust Object Notation, Language Server";

```suggestion
    description = "RON, Rust Object Notation, Language Server";
```
