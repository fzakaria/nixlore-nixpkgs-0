From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 22:50:22 +0000
Message-ID: <495956.rc2875084931@nixpkgs.nixlore.dev>
In-Reply-To: <495956.patch.31a29bdfe7d6@nixpkgs.nixlore.dev>
References: <495956@nixpkgs.nixlore.dev> <495956.patch.31a29bdfe7d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495956#discussion_r2875084931
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
> @@ -73,7 +73,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        --set AWT_TOOLKIT MToolkit
>  
>      mkdir -p $out/share/pixmaps

```suggestion
    mkdir -p $out/share/icons/hicolor/64x64/apps
```
