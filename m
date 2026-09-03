From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shap: 0.50.0 -> 0.52.0; python3Packages.slicer: cleanup, fix
Date: Thu, 03 Sep 2026 16:35:04 +0000
Message-ID: <559496.rc3926587088@nixpkgs.nixlore.dev>
In-Reply-To: <559496.patch.eb04e719954e@nixpkgs.nixlore.dev>
References: <559496@nixpkgs.nixlore.dev> <559496.patch.eb04e719954e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559496#discussion_r3926587088
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
> @@ -2,73 +2,81 @@
> [...]
>      slicer
>      tqdm
>    ];
>  
> -  pythonRelaxDeps = [
> -    "numba"
> -    "llvmlite"
> -  ];

shap has a tendency to break often, perhaps we should leave these in?
