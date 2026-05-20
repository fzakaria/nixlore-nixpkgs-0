From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anydesk: fix broken updateScript, fix multi-arch hash update, update 8.0.2 -> 8.0.3
Date: Wed, 20 May 2026 20:28:14 +0000
Message-ID: <518524.rc3276968581@nixpkgs.nixlore.dev>
In-Reply-To: <518524.patch.7adb433f3577@nixpkgs.nixlore.dev>
References: <518524@nixpkgs.nixlore.dev> <518524.patch.7adb433f3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518524#discussion_r3276968581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
> @@ -131,13 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
> -
>      mkdir -p $out/bin $out/share/{applications,doc/anydesk,icons/hicolor} $out/lib/systemd/system
>      install -m755 anydesk $out/bin/anydesk
>      cp copyright README $out/share/doc/anydesk
>      cp -r icons/hicolor/* $out/share/icons/hicolor/
>      cp systemd/anydesk.service $out/lib/systemd/system/anydesk.service
> -

Removing all those new lines makes things probably harder to read.
