From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenoh-c: fix CMake export, zenoh-cpp: fix CMake export
Date: Fri, 14 Aug 2026 09:51:13 +0000
Message-ID: <552603.rc3782721693@nixpkgs.nixlore.dev>
In-Reply-To: <552603.patch.61b68d4b3c2f@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev> <552603.patch.61b68d4b3c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603#discussion_r3782721693
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
> @@ -30,11 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
>      zenoh-c
>    ];
>  
> -  postInstall = ''

this is also fixed by the postPatch from https://github.com/eclipse-zenoh/zenoh-cpp/pull/790
