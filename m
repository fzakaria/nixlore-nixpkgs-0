From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Mon, 13 Apr 2026 16:24:42 +0000
Message-ID: <506820.rc3074366892@nixpkgs.nixlore.dev>
In-Reply-To: <506820.rc3036404854@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev> <506820.rc3036404854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#discussion_r3074366892
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    (fetchpatch {
> +      # [rocprofiler-sdk] stop manually setting warning flags on integration tests
> +      url = "https://github.com/ROCm/rocm-systems/commit/77b9f43b2f0aafafb7088d42cc31b756a716874d.patch";
> +      hash = "sha256-PHsHqBUus3vXxfSGlBQkADDiCk4mwcZos6LsvUw395w=";
> +      relative = "projects/rocprofiler-sdk";
> +      excludes = [ "tests/bin/roctx-pause-resume/CMakeLists.txt" ];
> +    })
> +  ];

Merging sooner is fine with me, my guess is that its gonna take a while anyway to merge these things upstream.
