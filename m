From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] uclibc-ng: improve detection of FPU, endianess and ABI
Date: Tue, 30 Dec 2025 18:06:42 +0000
Message-ID: <458935.rc2653564480@nixpkgs.nixlore.dev>
In-Reply-To: <458935.rc2653356441@nixpkgs.nixlore.dev>
References: <458935@nixpkgs.nixlore.dev> <458935.rc2653356441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458935#discussion_r2653564480
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -437,9 +437,25 @@ rec {
> [...]
> +        eabihf
> +        gnueabi
> +        gnueabihf
> +        musleabi
> +        musleabihf
> +        uclibceabi
> +        uclibceabihf
> +      ];

Done. Note that I followed the current practice (see `isGnu`, `isMusl`).
