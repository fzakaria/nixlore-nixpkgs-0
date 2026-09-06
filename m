From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sun, 06 Sep 2026 21:10:35 +0000
Message-ID: <547612.rc3945276043@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938215171@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938215171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3945276043
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -0,0 +1,99 @@
> [...]
> +    tests = {
> +      inherit (tests) pnpm;
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };
> +    };
> +
> +    updateScript = writeScript "pnpm-update-script" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts

I forgot to change it and didn't noticed because I had just entered a nix shell with it. Will change to @gepbird's suggestion
