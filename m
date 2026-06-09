From: "talal" <talal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Tue, 09 Jun 2026 13:51:13 +0000
Message-ID: <526191.rc3381147193@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3381078734@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3381078734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3381147193
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Wrapper
> +  nodejs,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "losange";
> +  version = "0.10.1";
> +
> +  __structuredAttrs = true;

Done.
