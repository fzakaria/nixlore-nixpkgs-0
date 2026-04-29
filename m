From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcld: 0.41.0 -> 0.55.0
Date: Wed, 29 Apr 2026 05:13:29 +0000
Message-ID: <514318.rc3158731793@nixpkgs.nixlore.dev>
In-Reply-To: <514318.rc3155232978@nixpkgs.nixlore.dev>
References: <514318@nixpkgs.nixlore.dev> <514318.rc3155232978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514318#discussion_r3158731793
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -43,9 +43,6 @@ buildGoModule (finalAttrs: {
>      ldflags+=" -X=github.com/temporalio/tcld/app.commit=$(cat COMMIT)"
>    '';
>  
> -  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
> -  patches = [ ./compgen.patch ];
> -

you are right - sorry. fixed.
