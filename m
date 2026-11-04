From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:25:13 +0000
Message-ID: <583190.rc4468740620@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.f7fc918b7602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468740620
X-GitHub-Login: nim65s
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

magnum-extras is packaged now, right ?
