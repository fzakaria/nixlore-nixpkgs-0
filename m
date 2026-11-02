From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 11:41:33 +0000
Message-ID: <581031.rc4441934812@nixpkgs.nixlore.dev>
In-Reply-To: <581031.rc4438379068@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev> <581031.rc4438379068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#discussion_r4441934812
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    git
> +    python3
> +  ];
> +
> +  # Upstream CI also skips the timing-bound tests on macOS.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

checking…
