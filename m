From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fcitx5 5.1.19
Date: Thu, 19 Mar 2026 19:55:41 +0000
Message-ID: <501011.rc2962383781@nixpkgs.nixlore.dev>
In-Reply-To: <501011.patch.5457e1827f22@nixpkgs.nixlore.dev>
References: <501011@nixpkgs.nixlore.dev> <501011.patch.5457e1827f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501011#discussion_r2962383781
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      (lib.cmakeBool "ENABLE_QT" enableQt)
> -    "-DSKK_DEFAULT_PATH=${skkDictionaries.l}/share/skk/SKK-JISYO.L"
> +    "-DSKK_PATH=${skkDictionaries.l}/share/skk/SKK-JISYO.L"

```suggestion
    "-DSKK_PATH=${skkDictionaries.l}/share/skk"
```
