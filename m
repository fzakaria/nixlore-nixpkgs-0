From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcag-lsp: init at 0.5.12
Date: Fri, 17 Apr 2026 08:58:26 +0000
Message-ID: <510740.rc3099019907@nixpkgs.nixlore.dev>
In-Reply-To: <510740.rc3097316027@nixpkgs.nixlore.dev>
References: <510740@nixpkgs.nixlore.dev> <510740.rc3097316027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510740#discussion_r3099019907
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcag-lsp/package.nix b/pkgs/by-name/wc/wcag-lsp/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  cargoHash = "sha256-gNTBUUHdJVvbmbBR1M/Gnfxb/2PkNm8AvqF/inzh93c=";
> +
> +  meta = {
> +    description = "A fast Language Server Protocol (LSP) implementation that checks HTML and JSX/TSX code for WCAG 2.1 accessibility violations in real-time.";
> +    mainProgram = "wcag-lsp";
> +    homepage = "https://github.com/maxischmaxi/wcag-lsp";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

> Do you think this could be better suited for the [NUR](https://github.com/nix-community/NUR) for the time being?
I think that's a great idea. I'll take a look on that as soon as I'll find some free time for it.

Thank you for your feedback,
Mariusz Gliwiński
