From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:57:04 +0000
Message-ID: <492805.rc2836309382@nixpkgs.nixlore.dev>
In-Reply-To: <492805.rc2836305331@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.rc2836305331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836309382
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,24 +7,37 @@
> [...]
> +    kdeclarative
> +  ];
>  
> -    runHook postInstall
> -  '';
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out/share/plasma/plasmoids/org.dhruv8sh.kara"
> +    "-DCMAKE_BUILD_TYPE=Release"

No worries, I appreciate it. Dropped the release type.
