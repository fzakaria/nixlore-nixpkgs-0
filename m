From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpg-tui: migrate to by-name, refactor
Date: Thu, 09 Apr 2026 21:57:54 +0000
Message-ID: <502645.rc3060883497@nixpkgs.nixlore.dev>
In-Reply-To: <502645.patch.a54161acd31b@nixpkgs.nixlore.dev>
References: <502645@nixpkgs.nixlore.dev> <502645.patch.a54161acd31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502645#discussion_r3060883497
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpg-tui/package.nix b/pkgs/by-name/gp/gpg-tui/package.nix
> @@ -43,19 +42,19 @@ rustPlatform.buildRustPackage rec {
>      libxkbcommon
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libiconv
> -    libresolv
> +    darwin.libiconv

The `libiconv` -> `darwin.libiconv` change looks unnecessary?
