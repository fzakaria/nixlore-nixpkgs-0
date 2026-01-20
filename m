From: "RobertCraigie" <RobertCraigie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 20 Jan 2026 16:52:35 +0000
Message-ID: <447604.rc2709223518@nixpkgs.nixlore.dev>
In-Reply-To: <447604.rc2708695469@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.rc2708695469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2709223518
X-GitHub-Login: RobertCraigie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      pkg-config
> +      pnpm
> +      pnpmConfigHook
> +    ];
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      fetcherVersion = 2;

Thanks, updated.
