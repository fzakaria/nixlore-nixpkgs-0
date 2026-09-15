From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 10:53:29 +0000
Message-ID: <557896.rc4014775344@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4003379550@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4003379550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4014775344
X-GitHub-Login: reckenrode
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

I went with `A` for consistency with Darwin. I could change it to `0` if that would be better.
