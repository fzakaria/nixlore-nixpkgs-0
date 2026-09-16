From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 16 Sep 2026 01:06:44 +0000
Message-ID: <557896.rc4021607144@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4003379550@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4003379550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4021607144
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

I'm fine leaving it as-is
