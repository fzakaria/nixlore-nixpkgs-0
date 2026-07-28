From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclip: 3.2.3 -> 3.2.4
Date: Tue, 28 Jul 2026 14:19:16 +0000
Message-ID: <545144.rc3666310105@nixpkgs.nixlore.dev>
In-Reply-To: <545144.patch.bf916636a208@nixpkgs.nixlore.dev>
References: <545144@nixpkgs.nixlore.dev> <545144.patch.bf916636a208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545144#discussion_r3666310105
X-GitHub-Login: pbsds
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

the PR is merged, but the commit is

https://github.com/user-attachments/assets/2ff8fc3a-c00b-4b55-93d6-827e2423dc6c

meaning it will 404 in the future.
Please update the commit or vendor the patch
