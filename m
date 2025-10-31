From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-lsp: init at 0.2.1
Date: Fri, 31 Oct 2025 05:18:24 +0000
Message-ID: <457061.rc2480190152@nixpkgs.nixlore.dev>
In-Reply-To: <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
References: <457061@nixpkgs.nixlore.dev> <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457061#discussion_r2480190152
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit-lsp/package.nix b/pkgs/by-name/co/commit-lsp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "LSP Server for providing linting and autocompletion inside of git commit messages";
> +    homepage = "https://github.com/texel-sensei/commit-lsp";
> +    changelog = "https://github.com/texel-sensei/commit-lsp/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Only;

>Only

👍 

https://github.com/texel-sensei/commit-lsp/blob/28c23cbb71eba9a2725aad7f94bd56b07bcb8b03/Cargo.toml#L8
