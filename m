From: "GodTamIt" <GodTamIt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: fix un-findable .desktop file
Date: Mon, 30 Mar 2026 17:39:00 +0000
Message-ID: <502014.rc3011260983@nixpkgs.nixlore.dev>
In-Reply-To: <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
References: <502014@nixpkgs.nixlore.dev> <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502014#discussion_r3011260983
X-GitHub-Login: GodTamIt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -61,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/usr/local/WebullDesktop/WebullDesktop $out/bin/webull-desktop
>      substituteInPlace $out/usr/share/applications/WebullDesktop.desktop \
>        --replace-fail Categories=Utiltity Categories=Finance

```suggestion
      --replace-fail Categories=Utiltity Categories=Finance \
```

I think there's an escape missing here.
