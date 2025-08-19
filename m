From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcat: 7.0.0 -> 7.1.2
Date: Tue, 19 Aug 2025 13:52:43 +0000
Message-ID: <434999.rc2285349329@nixpkgs.nixlore.dev>
In-Reply-To: <434999.patch.47562bbe4568@nixpkgs.nixlore.dev>
References: <434999@nixpkgs.nixlore.dev> <434999.patch.47562bbe4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434999#discussion_r2285349329
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
> @@ -19,11 +19,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://hashcat.net/files/hashcat-${version}.tar.gz";
> -    sha256 = "sha256-hCtx0NNLAgAFiCR6rp/smg/BMnfyzTpqSSWw8Jszv3U=";
> +    sha256 = "sha256-HN9tswWAiNfjiD9jUZtdNF29oBhOyOHhy5hOElXil/A=";
>    };
>  
>    patches = [

https://github.com/hashcat/hashcat/commit/13a7eaabf8c65eecaf18659a2eefd83d36f9186d fixed the shebangs in /tools, so the patch file and `patches` option should be removed.
