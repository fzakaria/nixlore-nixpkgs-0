From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 14 Sep 2026 08:22:40 +0000
Message-ID: <557896.rc4003379550@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.5776a35d7a79@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.5776a35d7a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4003379550
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
> @@ -180,20 +179,33 @@ let
> [...]
> +                ${stdenv.cc.targetPrefix}cc -shared \
> +                  -L "$out/lib" \
> +                  -Wl,--no-as-needed \
> +                  -licuuc \
> +                  -licudata \
> +                  -licui18n \
> +                  -licuio \
> +                  -o "$out/lib/libicucore.so.A"

It doesn't really matter, but on Linux the standard is to use numbers instead of letters, right?
