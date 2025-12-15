From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ron-lsp: init at 0.1.1
Date: Mon, 15 Dec 2025 17:11:52 +0000
Message-ID: <471068.rc2620208099@nixpkgs.nixlore.dev>
In-Reply-To: <471068.r3579273049@nixpkgs.nixlore.dev>
References: <471068@nixpkgs.nixlore.dev> <471068.r3579273049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471068#discussion_r2620208099
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ron-lsp/package.nix b/pkgs/by-name/ro/ron-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-Auq1XpZVDY9coxYEeeMNotsltR5e0RuZKQXbgi0hHUM=";
> +
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = " An LSP and CLI for RON files that provides autocomplete, diagnostics, go to definition, code actions, and hover support based on Rust type annotations ";

There is a trailing space. Also I can't remember if there is a policy about the description's length but I suggest to keep `description` shorter and then add `longDescription` if you want to add a more detailed description.
