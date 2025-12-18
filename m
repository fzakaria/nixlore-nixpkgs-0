From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-zip: init at 0.7.2
Date: Thu, 18 Dec 2025 17:11:48 +0000
Message-ID: <471827.rc2631893555@nixpkgs.nixlore.dev>
In-Reply-To: <471827.rc2629909161@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev> <471827.rc2629909161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827#discussion_r2631893555
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "prefix=$(out)"
> +  ];
> +
> +  buildFlags = [
> +    "release"
> +  ];
> +
> +  # Missing TCL libraries in Nixpkgs and I don't understand how to get them working

I would recommend not reviewing comments that are obviously for the package maintainer next time. They are not for you, and doesn't really add any value to the review.
