From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.4.2 -> 2.4.2-unstable-2024-11-25
Date: Sun, 26 Jul 2026 13:24:59 +0000
Message-ID: <533981.rc3652577527@nixpkgs.nixlore.dev>
In-Reply-To: <533981.rc3652548625@nixpkgs.nixlore.dev>
References: <533981@nixpkgs.nixlore.dev> <533981.rc3652548625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533981#discussion_r3652577527
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
> @@ -18,23 +18,18 @@
> [...]
>  
> -  patches = [
> -    (fetchpatch2 {
> -      url = "https://github.com/eiskaltdcpp/eiskaltdcpp/commit/5ab5e1137a46864b6ecd1ca302756da8b833f754.patch?full_index=1";
> -      hash = "sha256-GIdcIHKXNSbHxbiMGRPgfq2w/zNSfR/FhyyXayFWfg8=";
> -    })
> -  ];
> +  patches = [ ./patches/cmake-raise-minimum-version-to-3.10.0.patch ];

let me know if there is something else :sparkles:
