From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 29.0 -> 29.1
Date: Fri, 05 Sep 2025 18:45:30 +0000
Message-ID: <440372.rc2325805769@nixpkgs.nixlore.dev>
In-Reply-To: <440372.patch.96ff46705a69@nixpkgs.nixlore.dev>
References: <440372@nixpkgs.nixlore.dev> <440372.patch.96ff46705a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440372#discussion_r2325805769
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ln -s $src ./bitcoin-${finalAttrs.version}.tar.gz
>        gpg --no-autostart --batch --verify --status-fd 1 SHA256SUMS.asc SHA256SUMS > verify.log
>        ${verifyBuilderKeys}
> +      echo Checking ${checksums} for bitcoin-${finalAttrs.version}.tar.gz

Maybe surround the echo statement with double quotes and add a `...` at the end to match the style of the rest of the echo statements.
