From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 12:45:08 +0000
Message-ID: <493253.rc2840680239@nixpkgs.nixlore.dev>
In-Reply-To: <493253.rc2840536707@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev> <493253.rc2840536707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2840680239
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -86,6 +87,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      substituteInPlace packages/script/src/index.ts \
>        --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
>                       'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
> +
> +    # HACK https://github.com/anomalyco/opencode/issues/14444

Then this PR doesn't make sense. Could you elaborate?
