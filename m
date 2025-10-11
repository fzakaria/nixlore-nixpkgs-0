From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-toolchain-embedded-bin: init at 21.1.0
Date: Sat, 11 Oct 2025 15:37:24 +0000
Message-ID: <442850.rc2422965735@nixpkgs.nixlore.dev>
In-Reply-To: <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
References: <442850@nixpkgs.nixlore.dev> <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442850#discussion_r2422965735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix b/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    # Move docs
> +    mv $out/docs $out/CHANGELOG.md $out/README.md $out/VERSION.txt $out/ATfE-SBOM.spdx.json $doc/share/doc/${pname}/
> +    # Also move the overlay SBOM file if it exists
> +    mv $out/ATfE-SBOM-*-overlay.spdx.json $doc/share/doc/${pname}/ 2>/dev/null || true
> +
> +    # Move licenses
> +    mv $out/LICENSE.txt $out/THIRD-PARTY-LICENSES.txt $out/third-party-licenses $out/share/licenses/${pname}/

Using pname like this is highly discouraged
