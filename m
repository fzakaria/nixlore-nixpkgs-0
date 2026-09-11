From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Fri, 11 Sep 2026 15:19:41 +0000
Message-ID: <560248.rc3990618389@nixpkgs.nixlore.dev>
In-Reply-To: <560248.patch.5272dac3a18c@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.patch.5272dac3a18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r3990618389
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_1_x/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://libtorrent.org/";
> +    description = "Efficient feature complete C++ bittorrent implementation";
> +    changelog = "https://github.com/arvidn/libtorrent/blob/${finalAttrs.src.tag}/ChangeLog";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ ];

Why not add yourself as a maintainer?
