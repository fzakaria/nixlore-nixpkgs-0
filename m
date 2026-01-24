From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stc: init at 5.0
Date: Sat, 24 Jan 2026 23:13:31 +0000
Message-ID: <483439.rc2724693547@nixpkgs.nixlore.dev>
In-Reply-To: <483439.rc2724561584@nixpkgs.nixlore.dev>
References: <483439@nixpkgs.nixlore.dev> <483439.rc2724561584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483439#discussion_r2724693547
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stc/package.nix b/pkgs/by-name/st/stc/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    meson
> +    ninja
> +    validatePkgConfig
> +  ];
> +
> +  # pkg-config file is not installed in v5.0
> +  # Upstream added Meson support for generating it in a later commit:
> +  # See https://github.com/stclib/STC/commit/92751b4d04b2d980d640b28bd22a9cd651d77c6a

Thanks for the review!

Indeed looks like it is possible by using 2 patches upstream:

* https://github.com/stclib/STC/commit/92751b4d04b2d980d640b28bd22a9cd651d77c6a.patch
* https://github.com/stclib/STC/commit/0fa9ad03516ba0f71b38674f0ec631929368f385.patch
