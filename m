From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] industrializer: fix build
Date: Sun, 05 Oct 2025 13:29:18 +0000
Message-ID: <448765.rc2404486503@nixpkgs.nixlore.dev>
In-Reply-To: <448765.rc2404482735@nixpkgs.nixlore.dev>
References: <448765@nixpkgs.nixlore.dev> <448765.rc2404482735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448765#discussion_r2404486503
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
> @@ -48,8 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    strictDeps = true;
> -
> -  preConfigure = "./autogen.sh";
> +

I ran ``nixfmt``, and the diff indicated something changed, but I'm still not sure what.
A space got removed, I guess?
Very subtle indeed!
