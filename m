From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikz-editor: init at 0.5.2
Date: Fri, 24 Jul 2026 07:21:20 +0000
Message-ID: <534729.rc3643648784@nixpkgs.nixlore.dev>
In-Reply-To: <534729.rc3642259634@nixpkgs.nixlore.dev>
References: <534729@nixpkgs.nixlore.dev> <534729.rc3642259634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534729#discussion_r3643648784
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tikz-editor";
> +  version = "0.5.2";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-source";

It makes the store path easier to read and also improves the error message when something goes wrong.
