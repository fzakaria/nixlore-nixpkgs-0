From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 13:30:14 +0000
Message-ID: <493253.rc2840878873@nixpkgs.nixlore.dev>
In-Reply-To: <493253.rc2839858947@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev> <493253.rc2839858947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2840878873
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -29,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      src
>      node_modules
>      patches
> +    postPatch

This is needed or the fix doesn't work. Tested.
