From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eid-mw: use `finalAttrs` pattern
Date: Mon, 27 Oct 2025 23:14:36 +0000
Message-ID: <456307.rc2467390887@nixpkgs.nixlore.dev>
In-Reply-To: <456307.rc2467382084@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev> <456307.rc2467382084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307#discussion_r2467390887
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
> @@ -81,20 +84,21 @@ stdenv.mkDerivation rec {
>      ''
>        install -D ${eid-nssdb-in} $out/bin/eid-nssdb
>        substituteInPlace $out/bin/eid-nssdb \
> -        --replace "modutil" "${nssTools}/bin/modutil"
> +        --replace-fail "modutil" "${nssTools}/bin/modutil"

True. I'll do that tomorrow!
