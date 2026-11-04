From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 15:56:24 +0000
Message-ID: <583190.rc4469871574@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468740620@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468740620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4469871574
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # builds and tests
> +  withImguiIntegration ? true,
> +  withBulletIntegration ? false,
> +  withDartIntegration ? false,
> +  withEigenIntegration ? true,
> +  withGlmIntegration ? false,
> +  # FIXME
> +  withYogaIntegration ? false, # needs magnum-extras, not packaged yet

but not yoda, whatever that is ^^
