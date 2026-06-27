From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: 2026.03.23-5 -> 2026.06.05-11
Date: Sat, 27 Jun 2026 09:26:27 +0000
Message-ID: <535408.rc3485753391@nixpkgs.nixlore.dev>
In-Reply-To: <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
References: <535408@nixpkgs.nixlore.dev> <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535408#discussion_r3485753391
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -1,32 +1,51 @@
> [...]
> +    repo = "world_feed_integration_tests_data";
> +    rev = "30ecb0b3fe694a582edfacc2a7425b6f01f9fec6";
> +    hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
> +  };
> +
>    # https://codeberg.org/comaps/comaps/src/branch/main/data/countries.txt
> -  mapRev = 260321;
> +  mapRev = 260603;

How do we know when to update this?
