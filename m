From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Fri, 11 Sep 2026 19:24:54 +0000
Message-ID: <560248.rc3992669627@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc3990618389@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc3990618389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r3992669627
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

I don't think I am made to be a maintainer.

I mean.. a maintainer should understand how the program works to be able to fix it if something doesn't work anymore or if someone asks for an update, right?

And I just now was able to make it to work and that's because of the gpt helper; otherwise, it would have stayed as an update request from me and nothing more, since it's been two months from when I first made the update request.
