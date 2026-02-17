From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.minisbd: init at 0.9.3
Date: Tue, 17 Feb 2026 21:26:01 +0000
Message-ID: <491510.rc2819161875@nixpkgs.nixlore.dev>
In-Reply-To: <491510.patch.2572f96df44b@nixpkgs.nixlore.dev>
References: <491510@nixpkgs.nixlore.dev> <491510.patch.2572f96df44b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491510#discussion_r2819161875
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minisbd/default.nix b/pkgs/development/python-modules/minisbd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    filelock
> +    numpy
> +    onnxruntime
> +  ];

https://github.com/LibreTranslate/MiniSBD/blob/a7d57ba980f5632f28fcd1b07cf262d9c80db8f9/pyproject.toml#L40-L43
