From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:49:17 +0000
Message-ID: <430636.rc2260744859@nixpkgs.nixlore.dev>
In-Reply-To: <430636.rc2260692935@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.rc2260692935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260744859
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    qt6.qtbase
> +    qt6.qttools
> +    yaml-cpp
> +  ];
> +
> +  postPatch = ''
> +    # this is called via pkexec, which does not resolve symlinks, so the policy
> +    # needs to point at the symlinked path

Yes.
