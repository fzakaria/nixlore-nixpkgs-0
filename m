From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_audiolib: fmt -> fmt_11, unbreak
Date: Fri, 14 Aug 2026 16:47:23 +0000
Message-ID: <552375.rc3785636749@nixpkgs.nixlore.dev>
In-Reply-To: <552375.rc3783702411@nixpkgs.nixlore.dev>
References: <552375@nixpkgs.nixlore.dev> <552375.rc3783702411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552375#discussion_r3785636749
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -29,8 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      SDL2
> +    libogg # required by flac

it seems to be optional https://xiph.org/flac/api/index.html
