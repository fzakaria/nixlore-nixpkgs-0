From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeysAudio: 11.86 -> 11.87
Date: Sun, 23 Nov 2025 16:01:45 +0000
Message-ID: <464274.rc2554173413@nixpkgs.nixlore.dev>
In-Reply-To: <464274.rc2554140610@nixpkgs.nixlore.dev>
References: <464274@nixpkgs.nixlore.dev> <464274.rc2554140610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464274#discussion_r2554173413
X-GitHub-Login: antonmosich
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

I just removed the `fetchzip` changes from this PR, to just have the update in here.
A change to rely on archive.org will have to depend on this PR since 11.86 isn't archived.
