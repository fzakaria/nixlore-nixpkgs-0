From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flann, dartsim: fix build on darwin
Date: Mon, 17 Nov 2025 06:05:44 +0000
Message-ID: <462439.rc2532819939@nixpkgs.nixlore.dev>
In-Reply-To: <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev> <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439#discussion_r2532819939
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -54,6 +54,11 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''

```suggestion

  # ref. https://github.com/flann-lib/flann/pull/526 not merged yet
  postPatch = ''
```
