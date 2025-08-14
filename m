From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Thu, 14 Aug 2025 11:48:58 +0000
Message-ID: <431307.rc2276402889@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2269779061@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2269779061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2276402889
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -6,55 +6,51 @@
> [...]
> +  ];
> +
> +  # 1. Prevents the package from attempting to fetch libraries through the internet.
> +  # 2. Package expects "kdsingleapplication", in Nixpkgs: "kdsingleapplication-qt6".
> +  # 3. Removes code signing procedure for Darwin builds on v13, similar to v12.
> +  patches = [
> +    ./flameshot.patch
>    ];

I have broken them down into two smaller patches in the end, but they should be more readable too.
