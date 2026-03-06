From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart_frog_cli: init at 1.2.14
Date: Fri, 06 Mar 2026 05:55:56 +0000
Message-ID: <491078.rc2893991335@nixpkgs.nixlore.dev>
In-Reply-To: <491078.rc2893243404@nixpkgs.nixlore.dev>
References: <491078@nixpkgs.nixlore.dev> <491078.rc2893243404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491078#discussion_r2893991335
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  lib,
> +  buildDartApplication,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  callPackage,
> +}:
> +buildDartApplication rec {
> +  pname = "dart_frog_cli";

https://github.com/NixOS/nixpkgs/blob/943ba5b1a58e68eb9a2c284ba6e3b30ebfe45abe/pkgs/README.md?plain=1#L425
