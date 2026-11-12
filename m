From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Thu, 12 Nov 2026 12:20:53 +0000
Message-ID: <585531.rc4550344187@nixpkgs.nixlore.dev>
In-Reply-To: <585531.patch.09455a063bd0@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.patch.09455a063bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4550344187
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mctc-lib/package.nix b/pkgs/by-name/mc/mctc-lib/package.nix
> @@ -22,20 +22,16 @@ assert (
> [...]
> -    hash = "sha256-rlwUNeuLzgSWZXDKCFS/H82+oH23tEzhhILqC/ZV6PI=";
> +    hash = "sha256-LSqsg5P28ZKZhCvK9bJrzZF7kSivxmKoZEz0jR8VRLY=";
>    };
>  
>    patches = [
> -    # Allow dynamically linked jonquil as dependency. That then additionally
> -    # requires linking in toml-f
> -    ./meson.patch

Needs to be deletet in git?
