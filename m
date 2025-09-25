From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 25 Sep 2025 07:49:27 +0000
Message-ID: <445078.rc2378093590@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.163222ab2bf7@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.163222ab2bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2378093590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pymeshlab/default.nix b/pkgs/applications/graphics/pymeshlab/default.nix
> @@ -1,106 +1,87 @@
> [...]
> -    wrapQtAppsHook
>      python3Packages.pybind11
>    ];
>  
>    propagatedBuildInputs = [
> +    meshlab
>      python3Packages.numpy
> +    python3Packages.pythonImportsCheckHook

We should probably not propagate the hook.
