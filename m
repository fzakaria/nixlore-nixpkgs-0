From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Tue, 03 Feb 2026 11:59:35 +0000
Message-ID: <485489.rc2758724619@nixpkgs.nixlore.dev>
In-Reply-To: <485489.rc2756536541@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev> <485489.rc2756536541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#discussion_r2758724619
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddrescueview/package.nix b/pkgs/by-name/dd/ddrescueview/package.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>      pango
>    ];
>  
> -  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
> +  env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";

Yeah, fair enough. Fixed.
