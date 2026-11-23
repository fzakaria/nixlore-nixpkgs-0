From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] seaweedfs: 4.53 -> 4.55, init Rust components
Date: Mon, 23 Nov 2026 15:03:43 +0000
Message-ID: <592132.rc4667602768@nixpkgs.nixlore.dev>
In-Reply-To: <592132.rc4667025777@nixpkgs.nixlore.dev>
References: <592132@nixpkgs.nixlore.dev> <592132.rc4667025777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592132#discussion_r4667602768
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    zstd
> +  ];
> +
> +  meta = {
> +    inherit (seaweedfs.meta) homepage license;
> +
> +    description = "Lance maintenance job worker of Seaweedfs";
> +    maintainers = with lib.maintainers; [ alemonmk ];

Do I add myself though?
