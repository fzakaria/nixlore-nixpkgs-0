From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Tue, 28 Apr 2026 18:20:07 +0000
Message-ID: <491081.rc3156321732@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc2893250425@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc2893250425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r3156321732
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  versionCheckHook,
> +  callPackage,
> +  yq-go,
> +  testers,
> +  jaspr_cli,
> +}:
> +buildDartApplication rec {
> +  pname = "jaspr_cli";

I'm pretty sure we do replace `_` with `-` in many cases despite the upstream package having a different name. Dart packages do not allow for `-` in package names so everyone has to use `_`.
