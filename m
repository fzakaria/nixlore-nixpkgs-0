From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentrack: move to by-name, 2023.3.0 -> 2024.1.1-unstable-2025-10-29
Date: Thu, 30 Oct 2025 09:55:11 +0000
Message-ID: <456771.rc2477219272@nixpkgs.nixlore.dev>
In-Reply-To: <456771.rc2476651249@nixpkgs.nixlore.dev>
References: <456771@nixpkgs.nixlore.dev> <456771.rc2476651249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456771#discussion_r2477219272
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  wineWowPackages,
> +  onnxruntime,
> +  nix-update-script,
> +  withWine ? stdenv.targetPlatform.isx86_64,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opentrack";
> +  version = "unstable-2025-10-29";

Should it be `2024.1.1-unstable-2025-10-29` here, since we have previously tagged releases?
