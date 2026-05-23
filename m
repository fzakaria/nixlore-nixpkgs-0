From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] antigravity-cli: init at 1.0.1
Date: Sat, 23 May 2026 09:11:59 +0000
Message-ID: <522841.rc3292508781@nixpkgs.nixlore.dev>
In-Reply-To: <522841.patch.b05e76213925@nixpkgs.nixlore.dev>
References: <522841@nixpkgs.nixlore.dev> <522841.patch.b05e76213925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841#discussion_r3292508781
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  glibc,
> +}:
> +
> +let
> +  version = "1.0.1";
> +  buildId = "5826024320139264";

how do we know those values and the hashes? Ideally we'd want to be able to automate that, maybe an update script like https://github.com/NixOS/nixpkgs/blob/2181dddce137cb6fc447e33f4ed0817efb707373/pkgs/by-name/ra/racket/update.py but simpler
