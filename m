From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-lsp: 1.2.5 -> 2.0.1
Date: Thu, 24 Jul 2025 13:59:26 +0000
Message-ID: <428026.rc2228610732@nixpkgs.nixlore.dev>
In-Reply-To: <428026.rc2228370177@nixpkgs.nixlore.dev>
References: <428026@nixpkgs.nixlore.dev> <428026.rc2228370177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428026#discussion_r2228610732
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-lsp/package.nix b/pkgs/by-name/op/openscad-lsp/package.nix
> @@ -6,17 +6,17 @@
> [...]
> +  version = "2.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "Leathong";
>      repo = "openscad-LSP";
> -    rev = "dc1283df080b981f8da620744b0fb53b22f2eb84";
> -    hash = "sha256-IPTBWX0kKmusijg4xAvS1Ysi9WydFaUWx/BkZbMvgJk=";
> +    rev = "2ea567719d35fb50df99ac870643321afe125c47";

Thanks, and I add nix-update-script for it, following the way of mergirat package, what do you think?
