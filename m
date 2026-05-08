From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 14:43:22 +0000
Message-ID: <517800.rc3209413588@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3209413588
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
> @@ -31,9 +31,7 @@ sed -E -i "s/(nodejs_)../\1$nodeVersion/" $SCRIPT_DIR/package.nix
> [...]
>  sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIR/package.nix
>  
> -sed -E -i "s/(withAppleEmojis \? )false/\1true/" $SCRIPT_DIR/package.nix
>  nix-update signal-desktop --subpackage sticker-creator --version="$latestVersion"
> -sed -E -i "s/(withAppleEmojis \? )true/\1false/" $SCRIPT_DIR/package.nix
>  update-source-version signal-desktop \
>    --ignore-same-version \
>    --source-key=pnpmDeps

This can also be deleted since `pnpmDeps` no longer has two hashes.
```suggestion
```
