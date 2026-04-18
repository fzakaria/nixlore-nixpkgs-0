From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Sat, 18 Apr 2026 17:50:27 +0000
Message-ID: <510999.rc3105580505@nixpkgs.nixlore.dev>
In-Reply-To: <510999.rc3105421592@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev> <510999.rc3105421592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999#discussion_r3105580505
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf-oxide/default.nix b/pkgs/development/python-modules/pdf-oxide/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "pdf_oxide";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-V+rbPTiRX7UUstNjKRUU7GyAiV3dTFWTg8Kjpdxz5kA=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${finalAttrs.src}/Cargo.lock";
> +  };

@GaetanLepage there's a catch: `pdf-oxide` isn't packaged
