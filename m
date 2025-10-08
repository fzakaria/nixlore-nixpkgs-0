From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 12:33:38 +0000
Message-ID: <449868.rc2413707256@nixpkgs.nixlore.dev>
In-Reply-To: <449868.rc2413628955@nixpkgs.nixlore.dev>
References: <449868@nixpkgs.nixlore.dev> <449868.rc2413628955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449868#discussion_r2413707256
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
> @@ -70,7 +70,7 @@ mkDerivation rec {
>      })
>    ];
>  
> -  cmakeFlags = [ "-DWANT_QT5=ON" ];
> +  cmakeFlags = [ "-DWANT_QT5=ON" "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

thanks. formatted
