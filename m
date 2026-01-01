From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc2-smurf-detector: add package
Date: Thu, 01 Jan 2026 00:19:59 +0000
Message-ID: <475627.rc2656001821@nixpkgs.nixlore.dev>
In-Reply-To: <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev> <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627#discussion_r2656001821
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc2-smurf-detector/package.nix b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = with lib; {

nit: probably worth just dropping the scope to lib.maintainers and lib.licenses. 

https://github.com/NixOS/nixpkgs/issues/208242
