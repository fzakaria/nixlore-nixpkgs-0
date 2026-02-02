From: "YDX-2147483647" <YDX-2147483647@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_edusong:_4.0_=E2=86=92_4.2?=
Date: Mon, 02 Feb 2026 15:00:28 +0000
Message-ID: <465824.rc2754781039@nixpkgs.nixlore.dev>
In-Reply-To: <465824.patch.46d3ed7e0ab1@nixpkgs.nixlore.dev>
References: <465824@nixpkgs.nixlore.dev> <465824.patch.46d3ed7e0ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465824#discussion_r2754781039
X-GitHub-Login: YDX-2147483647
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edusong/package.nix b/pkgs/by-name/ed/edusong/package.nix
> @@ -18,11 +22,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
>    meta = {
>      description = "MOE Song font, a Song-style Chinese character typeface";
>      longDescription = ''
> -      A Song-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). The Song style is also referred to as 宋體, 宋体, sòngtǐ, 明體, 明体, or míngtǐ, in Chinese; 명조체, 明朝體, or myeongjo in Korean; 明朝体, みんちょうたい, or minchōtai in Japanese.
> +      A Song-style Chinese character typeface published by the Ministry of Education of the Republic of China (Taiwan). Its family name is MOESongUN (UN stands for Unicode). The Song style is also referred to as 宋體, 宋体, sòngtǐ, 明體, 明体, or míngtǐ, in Chinese; 명조체, 明朝體, or myeongjo in Korean; 明朝体, みんちょうたい, or minchōtai in Japanese.
>      '';
>      homepage = "https://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=48";

> moe.gov.tw doesn't even try to manage the versions properly

Guess what? They are revamping the website, and the [old homepage](https://language.moe.gov.tw/result.aspx?classify_sn=23&subclassify_sn=436&content_sn=48) now becomes 404.

New homepage: https://language.moe.gov.tw/material/info?m=9fe3fc3b-7fb3-4692-b6f0-7fe176d86ccb

The font files and the zip did not change.
