From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins: move env variable into env for structuredAttrs
Date: Mon, 06 Jul 2026 15:13:19 +0000
Message-ID: <524036.rc3529975356@nixpkgs.nixlore.dev>
In-Reply-To: <524036.patch.c6d7fb884018@nixpkgs.nixlore.dev>
References: <524036@nixpkgs.nixlore.dev> <524036.patch.c6d7fb884018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524036#discussion_r3529975356
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ obs-studio ];
>  
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];
> +  env.NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];

Same error as above.
