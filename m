From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: remove libgpod dependency/feature
Date: Fri, 18 Jul 2025 19:36:27 +0000
Message-ID: <426403.rc2216805738@nixpkgs.nixlore.dev>
In-Reply-To: <426403.rc2216385787@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev> <426403.rc2216385787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403#discussion_r2216805738
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -13,6 +13,7 @@
>    libXdmcp,
>    libcdio,
>    libebur128,
> +  withlibgpod ? false,

Done.
