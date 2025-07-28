From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Mon, 28 Jul 2025 01:35:00 +0000
Message-ID: <426830.rc2234279560@nixpkgs.nixlore.dev>
In-Reply-To: <426830.rc2234152095@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.rc2234152095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2234279560
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  postPatch = ''
> +    sed -i '/bs4==/d' requirements.txt
> +  '';
> +
> +  pythonImportsCheck = [
> +    "cppman"
> +  ];
> +

Added. `pytestCheckHook` is removed since this package did not use `pytest`.
