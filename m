From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: add darwin support
Date: Tue, 20 Oct 2026 20:35:08 +0000
Message-ID: <576533.rc4330012790@nixpkgs.nixlore.dev>
In-Reply-To: <576533.patch.55acb27cd768@nixpkgs.nixlore.dev>
References: <576533@nixpkgs.nixlore.dev> <576533.patch.55acb27cd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576533#discussion_r4330012790
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/darwin.nix b/pkgs/by-name/or/orca-slicer/darwin.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  inherit pname version;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/OrcaSlicer/OrcaSlicer/releases/download/v${finalAttrs.version}/OrcaSlicer_Mac_universal_V${finalAttrs.version}.dmg";

why not from source? https://www.orcaslicer.com/wiki/developer_reference/how_to_build/how_to_build_macos.html
