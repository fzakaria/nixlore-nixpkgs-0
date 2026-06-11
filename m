From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] togl, libtogl: init at 0.5.0
Date: Thu, 11 Jun 2026 17:06:56 +0000
Message-ID: <526149.rc3397753419@nixpkgs.nixlore.dev>
In-Reply-To: <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev> <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149#discussion_r3397753419
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togl/package.nix b/pkgs/by-name/to/togl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "togl";
> +  version = "0.5.0";
> +
> +  __structuredAttrs = true;

I *think* the new CI wants `strictDeps = true;` as well...
