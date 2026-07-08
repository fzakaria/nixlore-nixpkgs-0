From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Wed, 08 Jul 2026 06:45:39 +0000
Message-ID: <535855.rc3541785427@nixpkgs.nixlore.dev>
In-Reply-To: <535855.rc3541575064@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev> <535855.rc3541575064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#discussion_r3541785427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -408,6 +414,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # that trip up clang with format security enabled.
>    hardeningDisable = [ "format" ];
>  
> +  # TODO: Clean up on `staging`.
> +  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
> +

Yeah, I noticed that too, after I woke up and checked the builds. :face_with_peeking_eye:
