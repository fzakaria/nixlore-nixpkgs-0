From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 7.1.2 -> 8.0.0
Date: Mon, 02 Nov 2026 00:00:40 +0000
Message-ID: <581113.rc4437912382@nixpkgs.nixlore.dev>
In-Reply-To: <581113.patch.8bb246476707@nixpkgs.nixlore.dev>
References: <581113@nixpkgs.nixlore.dev> <581113.patch.8bb246476707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581113#discussion_r4437912382
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
> @@ -63,20 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
>          simplejson
>        ]
>      ))
> -    xxhash
>      zlib

This is probably no longer needed here, since it's dlopen and included in the darwin patching + linux rpath
