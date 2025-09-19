From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coq-lsp: init at 0.2.3+8.17
Date: Fri, 19 Sep 2025 09:22:30 +0000
Message-ID: <444262.rc2362293289@nixpkgs.nixlore.dev>
In-Reply-To: <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
References: <444262@nixpkgs.nixlore.dev> <444262.patch.de7810f3cc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444262#discussion_r2362293289
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coq-lsp/package.nix b/pkgs/by-name/co/coq-lsp/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    description = "Language Server Protocol implementation for Coq";
> +    longDescription = ''
> +      coq-lsp is a Language Server Protocol (LSP) implementation for the Coq
> +      proof assistant. It provides modern IDE features like syntax highlighting,
> +      error reporting, completion, and incremental compilation for Coq files.
> +    '';
> +    homepage = "https://github.com/ejgallego/coq-lsp";
> +    changelog = "https://github.com/ejgallego/coq-lsp/blob/0.2.3+8.20/CHANGES.md";

```suggestion
    changelog = "https://github.com/ejgallego/coq-lsp/blob/${finalAttrs.src.rev}/CHANGES.md";
```
