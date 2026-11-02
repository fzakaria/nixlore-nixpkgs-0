From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imgui: 1.91.4 -> 1.93.0, imtui: patch, dartsim: 6.15.0 -> 6.20.3
Date: Mon, 02 Nov 2026 11:16:04 +0000
Message-ID: <582140.rc4441707371@nixpkgs.nixlore.dev>
In-Reply-To: <582140.rc4441609070@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev> <582140.rc4441609070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140#discussion_r4441707371
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imtui/package.nix b/pkgs/by-name/im/imtui/package.nix
> @@ -35,6 +36,13 @@ stdenv.mkDerivation rec {
>      ++ lib.optional withCurl curl
>      ++ lib.optional withNcurses ncurses;
>  
> +  patches = [
> +    # update for keyboard interaction in imgui >=1.91.5
> +    (fetchpatch {

True, thanks, let's vendor it
