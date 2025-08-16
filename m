From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Sat, 16 Aug 2025 20:01:22 +0000
Message-ID: <432183.rc2280576601@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2280473361@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2280473361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2280576601
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxy-dummy-service/package.nix b/pkgs/by-name/ga/galaxy-dummy-service/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "--cross-file meson/x86_64-w64-mingw32.ini"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    cp GalaxyCommunication.exe $out/

I wasn't sure, since it's a Windows executable.
