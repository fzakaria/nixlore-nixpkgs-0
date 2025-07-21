From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] md-lsp: init at 0.1.1
Date: Mon, 21 Jul 2025 16:25:31 +0000
Message-ID: <427033.rc2219677791@nixpkgs.nixlore.dev>
In-Reply-To: <427033.rc2218096498@nixpkgs.nixlore.dev>
References: <427033@nixpkgs.nixlore.dev> <427033.rc2218096498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427033#discussion_r2219677791
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/md-lsp/package.nix b/pkgs/by-name/md/md-lsp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "md-lsp";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mahyarmirrashed"; # "matkrin";
> +    repo = "md-lsp";
> +    rev = "69f8f0f0fe3b5cebb6cfb0a3c686529e75540b05"; # modify this

They're just there to remind me to change it back to upstream before trying to merge this draft.
