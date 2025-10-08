From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: fix build against CMake >= 3.5
Date: Wed, 08 Oct 2025 12:03:23 +0000
Message-ID: <449868.rc2413628955@nixpkgs.nixlore.dev>
In-Reply-To: <449868.patch.fdd32b03b72c@nixpkgs.nixlore.dev>
References: <449868@nixpkgs.nixlore.dev> <449868.patch.fdd32b03b72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449868#discussion_r2413628955
X-GitHub-Login: SuperSandro2000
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

```suggestion
  cmakeFlags = [
    "-DWANT_QT5=ON"
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
  ];
```
the formatter wants that
