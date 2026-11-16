From: "KeksNino" <KeksNino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equibop: 3.2.2 -> 3.3.4
Date: Mon, 16 Nov 2026 20:42:53 +0000
Message-ID: <589090.rc4591280671@nixpkgs.nixlore.dev>
In-Reply-To: <589090.rc4590839060@nixpkgs.nixlore.dev>
References: <589090@nixpkgs.nixlore.dev> <589090.rc4590839060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589090#discussion_r4591280671
X-GitHub-Login: KeksNino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
> @@ -39,10 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    # disable auto update for bun
> -    substituteInPlace scripts/build/compileArrpc.mts \
> -      --replace-fail -baseline ""
> -
>      # Don't copy arrpc into app.asar
>      substituteInPlace package.json \
>        --replace-fail '"static",' '"static", "!static/dist/arrpc*",'

yes i didnt even see that, my bad. rich presence worked for me. just the registered games tab that was added by an update is a bit weird (in the sense that it showed up different app names) but that's very likely on discord web/equibop since it also happens when using the appimage. but rpc shows up fine on a profile.
