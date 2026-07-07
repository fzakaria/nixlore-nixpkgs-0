From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins: move env variable into env for structuredAttrs
Date: Tue, 07 Jul 2026 08:18:20 +0000
Message-ID: <524036.rc3534746970@nixpkgs.nixlore.dev>
In-Reply-To: <524036.rc3529972817@nixpkgs.nixlore.dev>
References: <524036@nixpkgs.nixlore.dev> <524036.rc3529972817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524036#discussion_r3534746970
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>      "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
> +  env.NIX_CFLAGS_COMPILE = [ "-Wno-error" ];

Yeah i think those were not caught above, and i completely overlooked that.
I kinda fell stupid but at least i'll remember now 😅
