From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Tue, 30 Jun 2026 21:59:23 +0000
Message-ID: <537184.rc3502070534@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3502070534
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
> @@ -0,0 +1,184 @@
> [...]
> +    libuuid
> +    curl
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "XEUS_CPP_BUILD_TESTS" false)
> +    (lib.cmakeBool "XEUS_CPP_USE_SHARED_XEUS" true)
> +    (lib.cmakeBool "XEUS_CPP_USE_SHARED_XEUS_CPP" true)

These 2 are the defaults (see https://github.com/compiler-research/xeus-cpp/blob/82f9064929138f60995bfa12d0b82a382ff6a1b0/CMakeLists.txt#L57)
