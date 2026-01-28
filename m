From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: apply upstream fix
Date: Wed, 28 Jan 2026 13:29:06 +0000
Message-ID: <484263.rc2736646938@nixpkgs.nixlore.dev>
In-Reply-To: <484263.rc2736629110@nixpkgs.nixlore.dev>
References: <484263@nixpkgs.nixlore.dev> <484263.rc2736629110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484263#discussion_r2736646938
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
> @@ -19,6 +20,13 @@ buildGoModule (finalAttrs: {
>  
>    subPackages = [ "cmd/mpd-mpris" ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/natsukagami/mpd-mpris/pull/76.patch";

Yes indeed, thanks (I used the parent commit which actually contains the fix; that one was a trivial change).
