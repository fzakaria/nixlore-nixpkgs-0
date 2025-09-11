From: "Michael-K-Williams" <Michael-K-Williams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Thu, 11 Sep 2025 17:35:28 +0000
Message-ID: <440557.rc2341884520@nixpkgs.nixlore.dev>
In-Reply-To: <440557.rc2341281042@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.rc2341281042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2341884520
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,222 @@
> [...]
> +    xorg.libXfixes
> +    xorg.libXi
> +    xorg.libXrandr
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libxcb
> +    xorg.libxshmfence
> +  ];

Created let and called from both build and runtime deps, as all are needed for both.
