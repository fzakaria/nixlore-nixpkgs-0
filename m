From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 11:16:03 +0000
Message-ID: <524799.rc3310459337@nixpkgs.nixlore.dev>
In-Reply-To: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3310459337
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  webkitgtk_4_1,
> +  glib-networking,
> +  wrapGAppsHook4,
> +  pnpmConfigHook,
> +  jq,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
finalAttrs is prefered over rec. just close parentheses at end and a the prefix finalAttrs. where needed
