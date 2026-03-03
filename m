From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 10:38:40 +0000
Message-ID: <495715.rc2877497658@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2877369340@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2877369340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2877497658
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/league-spartan/package.nix b/pkgs/by-name/le/league-spartan/package.nix
> @@ -17,19 +17,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ installFonts ];
>  
>    meta = {
> -    description = "Fantastic new revival of ATF's classic Spartan, a geometric sans-serif that has no problem kicking its enemies in the chest";
> +    description = "League Spartan Variable";

> I thought it was too long, and my editor started soft wrapping the line. I moved the more descriptive part to `longDescription` instead. If this is bad practice, I'll change it back.

I think that at least this description obeys these rules:

https://github.com/NixOS/nixpkgs/blob/fd2811259cf53b574d47e8f6fbf9591d82115f1c/pkgs/README.md?plain=1#L488-L496

And there are no recommendations there on the length. Also, I think it'd be nice to stick to upstream's description (on the right panel on GitHub) as much as possible.
