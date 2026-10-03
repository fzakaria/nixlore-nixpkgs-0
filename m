From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [9/10]
Date: Sat, 03 Oct 2026 01:54:57 +0000
Message-ID: <567137.rc4171235604@nixpkgs.nixlore.dev>
In-Reply-To: <567137.rc4170126350@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev> <567137.rc4170126350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137#discussion_r4171235604
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migmix/package.nix b/pkgs/by-name/mi/migmix/package.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      description = "High-quality Japanese font based on M+ fonts and IPA fonts";
> -    homepage = "http://mix-mplus-ipa.osdn.jp/migmix";
> +    homepage = "https://itouhiro.github.io/mixfont-mplus-ipa/migmix/";

The README from the first source lists itouhiro as the author
```
﻿MigMixフォント
      Copyright (C) 2002-2015 M+ FONTS PROJECT
      Copyright(c) Information-technology Promotion Agency, Japan (IPA), 2003-2011.


概要
----

MigMix（ミグミックス）フォントは、以下の2種類を
合成したTrueTypeフォントです。

* M+（エムプラス）フォント
* IPA（アイピーエー）ゴシック

M+のすべての文字を含み、
不足する漢字をIPAゴシックで補いました。



特徴
----

・太字（ボールド体）を用意しました。
　太字に、自動生成（擬似ボールド）ではなく、用意された字形が使われます。



ライセンス
----------

このフォントのライセンスは、
IPAフォントのライセンスに準じます。

IPAフォントのライセンスは、配布物に含まれる
IPA_Font_License_Agreement_v1.0.txt
をご覧ください。

このフォントをIPAフォントに置き換える場合は、
以下のWebサイトで「IPAゴシック（Ver.003.03）」を
入手してください。
http://ossipedia.ipa.go.jp/ipafont/

派生プログラム（MigMixフォント）を作成する過程で
フォント開発プログラム（FontForge）によって作成された追加のファイルであって
派生プログラムをさらに加工するにあたって利用できるファイル（*.sfdファイル）
は、以下の配布サイトから入手できます。
https://osdn.jp/cvs/view/mix-mplus-ipa/mixfont-mplus-ipa/mplus_outline_fonts/mig.d/sfd.d/



詳細
----

MigMixフォントの詳細、お問い合わせなどは以下の URL からお願いします。

M+とIPAの合成フォント
http://mix-mplus-ipa.osdn.jp/

mixfont-mplus-ipa フォーラム
http://osdn.jp/projects/mix-mplus-ipa/forums/9259/

-- 
Itou Hiroki <itouhiro at users dot osdn dot me>
```
