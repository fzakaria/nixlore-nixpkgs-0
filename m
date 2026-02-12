From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genefer: init at 25.12.0
Date: Thu, 12 Feb 2026 00:21:23 +0000
Message-ID: <474889.rc2796178377@nixpkgs.nixlore.dev>
In-Reply-To: <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
References: <474889@nixpkgs.nixlore.dev> <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474889#discussion_r2796178377
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genefer/package.nix b/pkgs/by-name/ge/genefer/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  autoconf,
> +  automake,
> +  libtool,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "genefer";
> +  version = "25.05.1";

How do you get this version number?
