From: "bahrom04" <bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 09:06:04 +0000
Message-ID: <433895.rc2278597757@nixpkgs.nixlore.dev>
In-Reply-To: <433895.rc2278575034@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev> <433895.rc2278575034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#discussion_r2278597757
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    polkit.dev
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [
> +    polkit.dev
> +  ];

We used polkit for pkexec, but we didn't use polkit D-Bus.
