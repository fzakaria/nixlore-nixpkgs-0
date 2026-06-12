From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 21:55:21 +0000
Message-ID: <530918.rc3406428663@nixpkgs.nixlore.dev>
In-Reply-To: <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev> <530918.patch.dfb51b5a0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#discussion_r3406428663
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "proxy";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-CAT05X9z8VBoDyZhVdMCUgpMtUe4wJvvROQc/sYHROs=";
> +  };
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;
> +  cargoHash = "sha256-JXKqLM9rosaeCQP+UnY49FI6dpTEfd//jUhTEHoeKqU=";
> +  doCheck = true;

Remove, this is the default value
