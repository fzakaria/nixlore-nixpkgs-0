From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: remove libgpod dependency/feature
Date: Fri, 18 Jul 2025 15:52:54 +0000
Message-ID: <426403.rc2216385787@nixpkgs.nixlore.dev>
In-Reply-To: <426403.patch.e5b653435f65@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev> <426403.patch.e5b653435f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403#discussion_r2216385787
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -13,6 +13,7 @@
>    libXdmcp,
>    libcdio,
>    libebur128,
> +  withlibgpod ? false,

just drop libgpod completely - if anyone needs it, they can still override
