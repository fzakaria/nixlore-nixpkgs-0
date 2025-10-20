From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 19:03:08 +0000
Message-ID: <453948.rc2445861194@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.43bc90dd2e51@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.43bc90dd2e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445861194
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
> @@ -23,7 +23,7 @@ let
>  in
>  buildNpmPackage (finalAttrs: {
>    # These have the same source, and must be the same version.
> -  inherit (rescript-editor-analysis) src version;
> +  inherit (vscode-extensions.chenglou92.rescript-vscode.rescript-editor-analysis) src version;

(This one especially could use a `let`…)
