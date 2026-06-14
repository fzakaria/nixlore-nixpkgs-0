From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.13.0 -> 8.14.0
Date: Sun, 14 Jun 2026 08:17:41 +0000
Message-ID: <531481.rc3409239098@nixpkgs.nixlore.dev>
In-Reply-To: <531481.r4492626057@nixpkgs.nixlore.dev>
References: <531481@nixpkgs.nixlore.dev> <531481.r4492626057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531481#discussion_r3409239098
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
> @@ -33,6 +33,10 @@ sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIR/package.
>  
>  nix-update signal-desktop --subpackage sticker-creator --version="$latestVersion"
>  update-source-version signal-desktop \
> +  "$latestVersion" \

Shouldn't this be taken care of by the `nix-update` above?
