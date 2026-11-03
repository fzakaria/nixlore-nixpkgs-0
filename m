From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Tue, 03 Nov 2026 19:59:53 +0000
Message-ID: <538579.rc4459789817@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r4459789817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    "-DSDL_VULKAN=OFF"
> +    # Vendored SDL2: skip the pipewire backend (no input).
> +    "-DSDL_PIPEWIRE=OFF"
> +    # Vendored openal-soft: ship no examples/tests.
> +    "-DALSOFT_EXAMPLES=OFF"
> +    "-DALSOFT_TESTS=OFF"
> +
> +    # For wayland support

We don't want to use vendored libs tbh
