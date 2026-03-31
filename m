From: "fauxmight" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: fix un-findable .desktop file
Date: Tue, 31 Mar 2026 04:33:33 +0000
Message-ID: <502014.rc3013444860@nixpkgs.nixlore.dev>
In-Reply-To: <502014.rc3011260983@nixpkgs.nixlore.dev>
References: <502014@nixpkgs.nixlore.dev> <502014.rc3011260983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502014#discussion_r3013444860
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -61,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s $out/usr/local/WebullDesktop/WebullDesktop $out/bin/webull-desktop
>      substituteInPlace $out/usr/share/applications/WebullDesktop.desktop \
>        --replace-fail Categories=Utiltity Categories=Finance

Thanks for taking a look. Yes, you're quite right.
