From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcag-lsp: init at 0.5.12
Date: Fri, 17 Apr 2026 01:03:18 +0000
Message-ID: <510740.rc3097316027@nixpkgs.nixlore.dev>
In-Reply-To: <510740.patch.6559d1109b9a@nixpkgs.nixlore.dev>
References: <510740@nixpkgs.nixlore.dev> <510740.patch.6559d1109b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510740#discussion_r3097316027
X-GitHub-Login: GraysonTinker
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

New packages without maintainers are not accepted; please add yourself or find another person to adopt the package.
