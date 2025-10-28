From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxmatcheq: fix build
Date: Tue, 28 Oct 2025 13:38:32 +0000
Message-ID: <455874.rc2469615041@nixpkgs.nixlore.dev>
In-Reply-To: <455874.patch.18042df49653@nixpkgs.nixlore.dev>
References: <455874@nixpkgs.nixlore.dev> <455874.patch.18042df49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455874#discussion_r2469615041
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -1,26 +1,32 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "brummer10";
>      repo = "GxMatchEQ.lv2";
> -    rev = "V${version}";
> -    sha256 = "0azdmgzqwjn26nx38iw13666a1i4y2bv39wk89pf6ihdi46klf72";
> +    rev = "V${finalAttrs.version}";
> +    hash = "sha256-4jg6DYkNRuNuQpOnsZfwJAZljBmBRzS6NcJKjv+r7Ss=";

Please decouple the `finalAttrs` change to a separate commit.
