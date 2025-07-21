From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Mon, 21 Jul 2025 20:27:22 +0000
Message-ID: <425607.rc2220241986@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213969755@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213969755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2220241986
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> +{
> +  lib,
> +  stdenv,
> +  callPackage,
> +  vscode-generic,
> +  fetchurl,
> +  extraCommandLineArgs ? "",
> +  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,

It does exist and I'm able to find source for darwin packages.
