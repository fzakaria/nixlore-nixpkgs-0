From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] md-lsp: init at 0.1.1
Date: Tue, 22 Jul 2025 06:44:08 +0000
Message-ID: <427033.rc2221388371@nixpkgs.nixlore.dev>
In-Reply-To: <427033.rc2220404629@nixpkgs.nixlore.dev>
References: <427033@nixpkgs.nixlore.dev> <427033.rc2220404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427033#discussion_r2221388371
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
> +    owner = "matkrin";
> +    repo = "md-lsp";
> +    rev = "e73dfb76024b1f544782da232297371874f4f058";

Just got confirmation that they added it upstream, I'll update soon.
