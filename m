From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panache: init at 2.18.0
Date: Mon, 23 Feb 2026 08:55:53 +0000
Message-ID: <489696.rc2839699631@nixpkgs.nixlore.dev>
In-Reply-To: <489696.rc2837440346@nixpkgs.nixlore.dev>
References: <489696@nixpkgs.nixlore.dev> <489696.rc2837440346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489696#discussion_r2839699631
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    installManPage target/man/*
> +  '';
> +
> +  meta = {
> +    description = "Formatter, linter, and LSP server for Pandoc Markdown, Quarto, and RMarkdown";
> +    homepage = "https://github.com/jolars/panache";
> +    changelog = "https://github.com/jolars/panache/blob/${finalAttrs.src.rev}/CHANGELOG.md";

Thanks, fixed!
