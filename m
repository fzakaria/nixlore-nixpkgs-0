From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amd-aiter: init at 0.1.11-post1
Date: Thu, 12 Mar 2026 00:13:46 +0000
Message-ID: <499014.rc2921607516@nixpkgs.nixlore.dev>
In-Reply-To: <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
References: <499014@nixpkgs.nixlore.dev> <499014.patch.c842253ddda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499014#discussion_r2921607516
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    psutil
> +    pybind11
> +    torch
> +  ];
> +
> +  pythonImportsCheck = [ "aiter" ];
> +
> +  doCheck = false;

Comment needed: most of the tests require gpu
