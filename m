From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 3.2.3 -> 3.2.4
Date: Wed, 29 Jul 2026 00:35:10 +0000
Message-ID: <545144.rc3670128450@nixpkgs.nixlore.dev>
In-Reply-To: <545144.rc3666310105@nixpkgs.nixlore.dev>
References: <545144@nixpkgs.nixlore.dev> <545144.rc3666310105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545144#discussion_r3670128450
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -2,20 +2,31 @@
> [...]
> +    # use pillow-heif, instead of pi-heif as it has been discontinued
> +    # https://github.com/bigcat88/pillow_heif/pull/431
> +    (fetchpatch {
> +      url = "https://github.com/yurijmikhalevich/rclip/commit/fa8514c1ddb0963b5746b92f67564624fae6e05a.patch";
> +      hash = "sha256-Bua9tIpRq2mWSQLP0dcHE8S0Ef7AZKvlOS5fXAqTcQY=";
> +      revert = true;
> +    })
> +  ];

I've updated the commit to the one from the main repo, instead of from the PR.
