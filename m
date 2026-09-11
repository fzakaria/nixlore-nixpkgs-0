From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Fri, 11 Sep 2026 02:16:06 +0000
Message-ID: <541907.c5628443476@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5628443476
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess using _that_ ocloc is somehow wrong?

```
Command was: /nix/store/5wqf6x0afky8yx0gx4ajacv9ry97lkbj-intel-compute-runtime-26.31.39395.13/bin/ocloc -output /build/kernel-af3901-f05dc7.out -file /build/kernel-025d10-d168e0.spv -output_no_suffix -spirv_input -device dg2 --format zebin -options -cl-fast-relaxed-math -ze-intel-enable-auto-large-GRF-mode -ze-opt-regular-grf-kernel integrator_intersect -ze-opt-large-grf-kernel shade_surface -ze-opt-no-local-to-generic -exclude_ir
Command was: /nix/store/5wqf6x0afky8yx0gx4ajacv9ry97lkbj-intel-compute-runtime-26.31.39395.13/bin/ocloc -output /build/kernel-af3901-f05dc7.out -file /build/kernel-025d10-d168e0.spv -output_no_suffix -spirv_input -device dg2,mtl,arl-h,bmg,lnl,ptl --format zebin -options "-cl-fast-relaxed-math -ze-intel-enable-auto-large-GRF-mode -ze-opt-regular-grf-kernel integrator_intersect -ze-opt-large-grf-kernel shade_surface -ze-opt-no-local-to-generic"
llvm-foreach:
Compilation from IR - skipping loading of FCL
Error! Loading of IGC library has failed! Filename: libigc.so.2
Error! IGC initialization failure. Error code = -6
```

Or I also have to set `IGC_INSTALL_DIR` 🤔
