From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: 11.86 -> 11.87
Date: Sun, 23 Nov 2025 15:10:04 +0000
Message-ID: <464274.rc2554140610@nixpkgs.nixlore.dev>
In-Reply-To: <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
References: <464274@nixpkgs.nixlore.dev> <464274.patch.a22cb31c9f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464274#discussion_r2554140610
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeysAudio/package.nix b/pkgs/by-name/mo/monkeysAudio/package.nix
> @@ -6,12 +6,19 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  version = "11.86";
> +  version = "11.87";

Maybe we can decouple the update from the `fetchzip` changes, to also test the web.archive.org changes easier?
