From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnreader: init at 1.0
Date: Sat, 14 Feb 2026 03:30:31 +0000
Message-ID: <490109.rc2806887575@nixpkgs.nixlore.dev>
In-Reply-To: <490109.patch.065f20904fee@nixpkgs.nixlore.dev>
References: <490109@nixpkgs.nixlore.dev> <490109.patch.065f20904fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490109#discussion_r2806887575
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnreader/package.nix b/pkgs/by-name/ln/lnreader/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "lnreader";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Yujonpradhananga";
> +    repo = "CLI-PDF-EPUB-reader";
> +    rev = "version";

This is an unversioned tag. As we have no idea what version this is actually meant to map to, this cannot be added to Nixpkgs.
