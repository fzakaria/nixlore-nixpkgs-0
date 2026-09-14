From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: add web assembly engines
Date: Mon, 14 Sep 2026 10:54:09 +0000
Message-ID: <562695.rc4004446737@nixpkgs.nixlore.dev>
In-Reply-To: <562695.rc4004166737@nixpkgs.nixlore.dev>
References: <562695@nixpkgs.nixlore.dev> <562695.rc4004166737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562695#discussion_r4004446737
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
> @@ -80,17 +92,44 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals withLibkrunSEV [
>      libkrun-sev
> +  ]
> +  ++ lib.optionals withWasmtime [
> +    wasmtime

Thx! I didn't know that.
