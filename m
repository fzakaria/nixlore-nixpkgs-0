From: "vokinn" <vokinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pesde: init at 0.7.3
Date: Wed, 22 Apr 2026 17:16:08 +0000
Message-ID: <512280.rc3125712089@nixpkgs.nixlore.dev>
In-Reply-To: <512280.rc3125360538@nixpkgs.nixlore.dev>
References: <512280@nixpkgs.nixlore.dev> <512280.rc3125360538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512280#discussion_r3125712089
X-GitHub-Login: vokinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    dbus
> +    sqlite
> +  ];
> +  buildFeatures = [ "bin" ];
> +  cargoBuildFlags = [
> +    "--bin"
> +    "pesde"
> +  ];

ur right, removed
