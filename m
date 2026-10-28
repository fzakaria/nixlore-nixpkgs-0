From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 13:42:13 +0000
Message-ID: <579996.rc4401289532@nixpkgs.nixlore.dev>
In-Reply-To: <579996.rc4399590718@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.rc4399590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4401289532
X-GitHub-Login: jvanbruegge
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

If you look at `src/Pure/Admin/component_vampire.scala` (from the repo) you see it uses 5.1
