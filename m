From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/warzone2100: add campaign cutscenes by default
Date: Sat, 03 Jan 2026 14:55:33 +0000
Message-ID: <476302.rc2658962347@nixpkgs.nixlore.dev>
In-Reply-To: <476302.rc2658942107@nixpkgs.nixlore.dev>
References: <476302@nixpkgs.nixlore.dev> <476302.rc2658942107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476302#discussion_r2658962347
X-GitHub-Login: hustlerone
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

https://github.com/user-attachments/assets/8869540a-b1e4-45c9-a4b1-36c2bc260070

[I just followed what README.md said](https://github.com/Warzone2100/warzone2100/?tab=readme-ov-file#installation), although it might not matter, I see the one hosted on Github appearing with more frequency, maybe that's where they want you to download from now on?
