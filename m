From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Tue, 17 Feb 2026 09:31:30 +0000
Message-ID: <489687.rc2815863795@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2815863795
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "weathr";
> +    rev = "v1.2.3";
> +    sha256 = "sha256-HZhrR3TzVLtkEGkvlKXmMVsZDu5iJ3GQOQyHL1pE7lc=";
> +  };
> +
> +  cargoHash = "sha256-Yn333vSD1GmLpqvtzrSJliZmtEyaDw5HmCdqnxGw3MI=";
> +
> +  doCheck = false;

Please try to add checks, skip the ones requiring network access. You can see the PR I made to get the idea. https://github.com/NixOS/nixpkgs/pull/491303
