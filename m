From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add stefanboca; topcoat-cli: init at 0.6.2
Date: Wed, 19 Aug 2026 07:14:21 +0000
Message-ID: <554154.rc3810831538@nixpkgs.nixlore.dev>
In-Reply-To: <554154.patch.60904ac91e35@nixpkgs.nixlore.dev>
References: <554154@nixpkgs.nixlore.dev> <554154.patch.60904ac91e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554154#discussion_r3810831538
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "topcoat-cli";
> +  version = "0.6.2";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {

It's preferred to fetch from the original source when possible.
