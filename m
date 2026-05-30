From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flatbuddy: init
Date: Sat, 30 May 2026 08:53:10 +0000
Message-ID: <520605.rc3328481777@nixpkgs.nixlore.dev>
In-Reply-To: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev> <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605#discussion_r3328481777
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  jq,
> +  flatpak,
> +  flatpak-builder,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "flatbuddy";
> +  version = "0.1.0";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

> If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning or tagging scheme - then the latest upstream version in the above schema should be 0.


```suggestion
  version = "0-unstable-2026-05-14";
```
Don't forget to adjust your commit message and pr title
