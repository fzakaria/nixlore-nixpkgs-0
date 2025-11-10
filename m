From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ydata-profiling: 4.16.1 -> 4.17.0
Date: Mon, 10 Nov 2025 02:32:28 +0000
Message-ID: <457898.rc2508548105@nixpkgs.nixlore.dev>
In-Reply-To: <457898.rc2504936112@nixpkgs.nixlore.dev>
References: <457898@nixpkgs.nixlore.dev> <457898.rc2504936112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457898#discussion_r2508548105
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
> @@ -31,20 +31,21 @@
> [...]
>      owner = "ydataai";
>      repo = "ydata-profiling";
>      tag = "v${version}";
> -    hash = "sha256-gmMEW1aAwBar/xR22Wm98hbjP20ty3idvxfqCJ1uRGM=";
> +    hash = "sha256-5CGFchkXyhALiWRTNEvWsfU+hMXeL/geNO/5i5ZKcmg=";
>    };
>  
>    preBuild = ''

Moved to `postPatch`
