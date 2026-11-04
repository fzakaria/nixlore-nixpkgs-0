From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 18:32:41 +0000
Message-ID: <583190.rc4471637817@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4468740620@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4468740620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4471637817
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

So yoga is https://github.com/react/yoga, a c++20 layout engine by meta. Packaged in [3ed0605](https://github.com/NixOS/nixpkgs/pull/583190/commits/3ed0605b1cbefc44ca9b3a0d2bc9fab45b4ab86d) and used in [d6caa09](https://github.com/NixOS/nixpkgs/pull/583190/commits/d6caa09a009e85e573f985ce5be1c435c9c6344b).
