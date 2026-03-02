From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Mon, 02 Mar 2026 21:40:28 +0000
Message-ID: <472655.rc2874795757@nixpkgs.nixlore.dev>
In-Reply-To: <472655.r3878807912@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.r3878807912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2874795757
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -97,6 +97,7 @@ mkDerivation (
>            done
>        fi
>  
> +      ${lib.optionalString (lib.hasAttr "devTools" args) ''devTools="${lib.concatStringsSep " " args.devTools}"''}

Could you explain how come this is needed all of a sudden?
