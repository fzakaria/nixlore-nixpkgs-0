From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 10 Dec 2025 13:25:38 +0000
Message-ID: <459211.rc2606656396@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2606561178@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2606561178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2606656396
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -53,23 +62,44 @@ buildGoModule rec {
> [...]
> +      "loong64-linux" # Added in 2.1.0: https://github.com/containerd/nerdctl/pull/2533
> +
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +      "s390x-linux"
> +
> +      "x86_64-freebsd"
> +    ];

Sure. Reverted in https://github.com/NixOS/nixpkgs/pull/459211/commits/1b0cd8f6308b5fb4583784ccbb8a16ebe5fb9de5
