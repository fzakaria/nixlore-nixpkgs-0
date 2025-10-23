From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbit: init at 0.1.5, nixos/nixbit: init module
Date: Thu, 23 Oct 2025 10:01:20 +0000
Message-ID: <454801.rc2454585449@nixpkgs.nixlore.dev>
In-Reply-To: <454801.patch.6e978ef038fd@nixpkgs.nixlore.dev>
References: <454801@nixpkgs.nixlore.dev> <454801.patch.6e978ef038fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454801#discussion_r2454585449
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbit/package.nix b/pkgs/by-name/ni/nixbit/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ xvfb-run ];
> +
> +  buildInputs = [
> +    kdePackages.kcoreaddons
> +    kdePackages.ki18n
> +    kdePackages.kconfig
> +    kdePackages.kirigami

another small nit, this could be alphabetical or otherwise easier to extend order in the future.
