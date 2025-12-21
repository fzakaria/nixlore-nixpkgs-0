From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: init at 0.18.0
Date: Sun, 21 Dec 2025 04:23:28 +0000
Message-ID: <469778.rc2637535979@nixpkgs.nixlore.dev>
In-Reply-To: <469778.rc2616868966@nixpkgs.nixlore.dev>
References: <469778@nixpkgs.nixlore.dev> <469778.rc2616868966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469778#discussion_r2637535979
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-DKxNV5oSMiltAsWIRJAre4HmmuNgZYBKJpbMBflI9y4=";
> +  };
> +
> +  pnpmDeps = pnpm_10.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 1;
> +    hash = "sha256-GygN945QzAj7fp5QeKVIaqzErqFLkjt0fg1iQGDC8Ec=";

OK, we should use `fetcherVersion` = 2` instead.
