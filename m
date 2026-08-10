From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Mon, 10 Aug 2026 21:35:36 +0000
Message-ID: <453502.rc3753564967@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r3753564967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    (cmakeBool "ENABLE_VCPKG" false)
> +    (cmakeBool "DISABLE_SEMVER_VERIFICATION" true)
> +    (cmakeBool "DISABLE_LIBSYSTEMD_FEATURE" true) # Disable direct integration to use resolvectl fallback
> +    (cmakeFeature "ZITI_SDK_DIR" "${ziti_sdk_src}")
> +    (cmakeFeature "ZITI_SDK_VERSION" "1.8.5")

Where is that version coming from?
