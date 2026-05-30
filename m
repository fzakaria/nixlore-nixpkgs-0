From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flatbuddy: init
Date: Sat, 30 May 2026 08:56:26 +0000
Message-ID: <520605.rc3328484711@nixpkgs.nixlore.dev>
In-Reply-To: <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev> <520605.patch.36c02c566d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605#discussion_r3328484711
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  flatpak,
> +  flatpak-builder,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "flatbuddy";
> +  version = "0.1.0";
> +

```suggestion
  __structuredAttrs = true;

```
