From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 09:36:22 +0000
Message-ID: <493253.rc2839858947@nixpkgs.nixlore.dev>
In-Reply-To: <493253.patch.0a5c0356036a@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev> <493253.patch.0a5c0356036a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2839858947
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -29,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      src
>      node_modules
>      patches
> +    postPatch

Unused
