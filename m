From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angle: init at 7258
Date: Mon, 04 Aug 2025 09:06:32 +0000
Message-ID: <429389.rc2250876028@nixpkgs.nixlore.dev>
In-Reply-To: <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
References: <429389@nixpkgs.nixlore.dev> <429389.patch.e77bf38e5f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429389#discussion_r2250876028
X-GitHub-Login: fgaz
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

These overlap with `libGL`, but that's fine because ANGLE is a drop-in replacement. Is my understanding correct?
