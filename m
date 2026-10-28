From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 14:41:23 +0000
Message-ID: <579996.rc4401970574@nixpkgs.nixlore.dev>
In-Reply-To: <579996.rc4399590718@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.rc4399590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4401970574
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -49,104 +45,48 @@ let
> [...]
>      '';
> +  };
>  
> -    installPhase = ''
> -      mkdir -p $out/lib
> -      cp libsha1.so $out/lib/
> -    '';
> +  vampire' = vampire.override {

Downloading the tarballs though, it seems that they still bundle vampire-4.8-2, the rebuild with arm64-darwin sources, inside them. Also, checking the main repos, vampire is still listed as vampire 4.8-2 under `Admin/components/main`, which is where it pulls versions needed for the release I think. Might be that they've updated the build scripts to build a new version, but haven't switched over to it?
