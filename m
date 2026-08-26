From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: init at 1.0.0
Date: Wed, 26 Aug 2026 03:38:30 +0000
Message-ID: <556378.rc3859447096@nixpkgs.nixlore.dev>
In-Reply-To: <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
References: <556378@nixpkgs.nixlore.dev> <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556378#discussion_r3859447096
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "scalable-cli";
> +  version = "1.0.0";
> +
> +  strictDeps = true;

```suggestion
```
this is the default for `buildRustPackage`
