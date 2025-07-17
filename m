From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 19:08:27 +0000
Message-ID: <425607.rc2214088335@nixpkgs.nixlore.dev>
In-Reply-To: <425607.rc2213969755@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.rc2213969755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2214088335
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

This was copied over from Cursor's package.nix, and they do provide a package for MacOS. I'll change or resolve this once I'm able to confirm what the darwin package download link is.
