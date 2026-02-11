From: "Rixxc" <Rixxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-keylookup: init at 0.10.0
Date: Wed, 11 Feb 2026 15:40:46 +0000
Message-ID: <489352.rc2793997898@nixpkgs.nixlore.dev>
In-Reply-To: <489352.rc2793923847@nixpkgs.nixlore.dev>
References: <489352@nixpkgs.nixlore.dev> <489352.rc2793923847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489352#discussion_r2793997898
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-keylookup/package.nix b/pkgs/by-name/ag/age-keylookup/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  vendorHash = "sha256-xSdnfVLbQuKvGkQhQciUtG123OV3QgxqzJl+fbh7WrI=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/FiloSottile/torchwood";
> +    description = "A tool to look up age public keys from a keyserver";

Thanks for the suggestion. I've fixed it and force-pushed the change.
