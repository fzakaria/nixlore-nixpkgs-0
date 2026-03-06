From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Fri, 06 Mar 2026 05:36:34 +0000
Message-ID: <491081.rc2893936543@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc2893250425@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc2893250425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r2893936543
X-GitHub-Login: KristijanZic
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

https://github.com/NixOS/nixpkgs/blob/943ba5b1a58e68eb9a2c284ba6e3b30ebfe45abe/pkgs/README.md?plain=1#L425
