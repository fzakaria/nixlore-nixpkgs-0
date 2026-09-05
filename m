From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: init at 1.0.0
Date: Sat, 05 Sep 2026 12:38:43 +0000
Message-ID: <556378.rc3940652629@nixpkgs.nixlore.dev>
In-Reply-To: <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
References: <556378@nixpkgs.nixlore.dev> <556378.patch.78415ceec40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556378#discussion_r3940652629
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "scalable-cli";
> +  version = "1.0.0";
> +
> +  __structuredAttrs = true;

Please add strictDeps = true as well
