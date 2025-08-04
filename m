From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Mon, 04 Aug 2025 09:59:37 +0000
Message-ID: <429389.rc2251002129@nixpkgs.nixlore.dev>
In-Reply-To: <429389.rc2250876028@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.rc2250876028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2251002129
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +        "EGL"
> +        "EGL_vulkan_secondaries"
> +        "GLESv1_CM"
> +        "GLESv2"
> +        "GLESv2_vulkan_secondaries"
> +        "GLESv2_with_capture"
> +        "VkICD_mock_icd"
> +        "feature_support"

Specifically just OpenGL ES but yes.

> ANGLE currently provides translation from OpenGL ES 2.0, 3.0 and 3.1 to Vulkan, desktop OpenGL, OpenGL ES, Direct3D 9, and Direct3D 11. Future plans include ES 3.2, translation to Metal and MacOS, Chrome OS, and Fuchsia support.
