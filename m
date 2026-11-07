From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sat, 07 Nov 2026 10:33:37 +0000
Message-ID: <583190.rc4501320035@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4485998269@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4485998269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4501320035
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-examples/package.nix b/pkgs/by-name/ma/magnum-examples/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  # The following examples are currently failing:
> +
> +  # fails
> +  # unit tests for magnum's withVulkan fail
> +  withTexturedtriangleVulkanExample ? false,
> +  withTriangleVulkanExample ? false,
> +  # withTriangleSokolExample fails with:

Alright, sorry, then the example is even more broken than I thought. Just don't even include it for now, I'll see if it can be fixed at all.

(The `Configuration::WindowFlag` errors should however work and produce just deprecation warnings by default, unless you disable `MAGNUM_BUILD_DEPRECATED` which you don't seem to do.)
