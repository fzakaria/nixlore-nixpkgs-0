From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/warzone2100: add campaign cutscenes by default
Date: Sat, 03 Jan 2026 14:09:44 +0000
Message-ID: <476302.rc2658942107@nixpkgs.nixlore.dev>
In-Reply-To: <476302.patch.5e5afaf46a78@nixpkgs.nixlore.dev>
References: <476302@nixpkgs.nixlore.dev> <476302.patch.5e5afaf46a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476302#discussion_r2658942107
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
> @@ -36,19 +36,18 @@
> [...]
>  
>  let
> -  pname = "warzone2100";
> -  sequences_src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/warzone2100/Videos/high-quality-en/sequences.wz";
> -    sha256 = "90ff552ca4a70e2537e027e22c5098ea4ed1bc11bb7fc94138c6c941a73d29fa";
> +  sequences = fetchurl {
> +    url = "https://github.com/Warzone2100/wz-sequences/releases/download/v3/high-quality-en-sequences.wz";

Why the source change? As far as I can see the official website points to sourceforge (download now → all downloads and platforms → campaign videos).
