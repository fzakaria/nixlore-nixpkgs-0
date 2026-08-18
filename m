From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Tue, 18 Aug 2026 18:57:33 +0000
Message-ID: <458569.rc3807036239@nixpkgs.nixlore.dev>
In-Reply-To: <458569.rc3629426671@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev> <458569.rc3629426671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#discussion_r3807036239
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-eMhhoONOUNRDx+vxzkcv9AE2XE3mQ8XLH2QqlgDbXeI=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  # Version check disabled: binary reports 0.1.0 while git tag is v1.1.46

done, set env.CLI_VERSION = finalAttrs.version and re-enabled versionCheckHook. binary now reports the correct version.
