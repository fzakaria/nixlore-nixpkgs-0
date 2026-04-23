From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfpool: init at 1.2.0
Date: Thu, 23 Apr 2026 22:06:40 +0000
Message-ID: <509048.rc3134187343@nixpkgs.nixlore.dev>
In-Reply-To: <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
References: <509048@nixpkgs.nixlore.dev> <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509048#discussion_r3134187343
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-PGCzlnu7YxueQ16uae2818I9vXWdMRFRGaFzg2DIIgo=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-ephKNAJ9PtTz/EN9dGFn6LnIySU0g/GNz8Jg9JDKTSI=";
> +
> +  postPatch = ''
> +    # instead of downloading the surfpool-web-ui at build time, we fetch it beforehand and use it

add a link to https://github.com/solana-foundation/surfpool/pull/628 in comment
