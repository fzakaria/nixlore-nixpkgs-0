From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 6.13 -> 6.15
Date: Mon, 25 May 2026 19:29:12 +0000
Message-ID: <523438.rc3299680511@nixpkgs.nixlore.dev>
In-Reply-To: <523438.patch.e2e2418e6028@nixpkgs.nixlore.dev>
References: <523438@nixpkgs.nixlore.dev> <523438.patch.e2e2418e6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523438#discussion_r3299680511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with lib.licenses; [ gpl3Plus ];

```suggestion
    license = lib.licenses.gpl3Plus;
```
