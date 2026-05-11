From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: verify that licenses aren't derivations
Date: Mon, 11 May 2026 02:14:29 +0000
Message-ID: <518906.rc3216002779@nixpkgs.nixlore.dev>
In-Reply-To: <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
References: <518906@nixpkgs.nixlore.dev> <518906.patch.ab2fe22124e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518906#discussion_r3216002779
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -16,12 +16,10 @@ let
> [...]
>      findFirst
>      getName
> -    isDerivation
>      length
>      concatMap
>      mutuallyExclusive
>      optional
> -    optionalString

These were unused.
