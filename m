From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrcget: 2.1.0 -> 2.2.0
Date: Sat, 19 Sep 2026 12:11:04 +0000
Message-ID: <564408.rc4053137814@nixpkgs.nixlore.dev>
In-Reply-To: <564408.patch.b6f6f5d7003e@nixpkgs.nixlore.dev>
References: <564408@nixpkgs.nixlore.dev> <564408.patch.b6f6f5d7003e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564408#discussion_r4053137814
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -22,24 +23,32 @@
> [...]
> +
> +    # Make npm ci pass by adding missing packages to package-lock.json
> +    ./sync-package-lock.patch
> +  ];
> +
> +  cargoPatches = [
> +    # Update charabia crate to v0.10.0 to allow caching of Lindera dictionaries
> +    ./update-to-charabia-0.10.0.patch

Perhaps add links to the upstream PRs here :D
