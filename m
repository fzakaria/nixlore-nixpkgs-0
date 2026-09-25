From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Fri, 25 Sep 2026 21:54:48 +0000
Message-ID: <560248.rc4108949929@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc3990618389@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc3990618389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4108949929
X-GitHub-Login: Boosted-Bonobo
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

I think I will wait for somebody with more knowledge to take over.
Maybe a qbittorrent or deluge maintainer would be interested.( @Anton-Latukha @kashw2 @an1nf )
So until this gets merged, anyone can build from this PR and use the new libtorrent.
