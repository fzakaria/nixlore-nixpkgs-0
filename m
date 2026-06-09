From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Tue, 09 Jun 2026 13:54:10 +0000
Message-ID: <526191.rc3381169474@nixpkgs.nixlore.dev>
In-Reply-To: <526191.rc3381078734@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.rc3381078734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3381169474
X-GitHub-Login: kybe236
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

> I think when rebasing the CI also wants this.

fyi `buildRustPackage` sets `strictDeps = true;` by default
