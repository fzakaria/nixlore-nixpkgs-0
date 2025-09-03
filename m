From: "DJ-Laser" <DJ-Laser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdl: Add ffmpeg as a dependency of scdl
Date: Wed, 03 Sep 2025 04:12:34 +0000
Message-ID: <439763.rc2317709010@nixpkgs.nixlore.dev>
In-Reply-To: <439763.rc2317699840@nixpkgs.nixlore.dev>
References: <439763@nixpkgs.nixlore.dev> <439763.rc2317699840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439763#discussion_r2317709010
X-GitHub-Login: DJ-Laser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
> @@ -16,16 +17,19 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      termcolor
> +      requests
> +      tqdm
> +      pathvalidate
> +      soundcloud-v2
> +      filelock
> +    ]
> +    ++ [ ffmpeg ];

Thanks! I'll amend my commit :)
