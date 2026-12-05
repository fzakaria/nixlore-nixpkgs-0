From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Sat, 05 Dec 2026 08:38:55 +0000
Message-ID: <596440.rc4810067913@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.18446917204a@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.18446917204a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4810067913
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
> @@ -204,7 +204,6 @@ stdenv.mkDerivation (finalAttrs: {
>        set -eu -o pipefail
>  
>        nix-update eden
> -      nix-update eden.nx_tzdb

Please add `passthru.updateScript = nix-update-script { };` to the new `tzdb_to_nx` package so it keeps being updated after this change.
