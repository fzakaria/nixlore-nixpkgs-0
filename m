From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Sat, 12 Sep 2026 09:24:37 +0000
Message-ID: <560248.rc3995772449@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc3990618389@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc3990618389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r3995772449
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

IMO, maintainer is mostly someone responsible for testing and making sure everything works, at least for their use cases. It doesn't need to necessarily be someone that deeply understands how the package works; of course this is a plus, but I much prefer to have one maintainer that respond to review requests that may not be the most knowledgeable person than having no maintainers for the package.

Adding a new package without a maintainer is also a no go in general, even if in theory this is a package update.
