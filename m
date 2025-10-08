From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.hipblaslt
Date: Wed, 08 Oct 2025 11:51:11 +0000
Message-ID: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs#rocmPackages.hipblaslt`
or
`nix-build '<nixpkgs>' -A rocmPackages.hipblaslt`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
hipblaslt-6.5-unstable> Job completed: /build/client_extop_layernorm-gfx908-66dc96.o
hipblaslt-6.5-unstable> Job completed: /build/client_extop_layernorm-gfx90a-1cdffe.o
hipblaslt-6.5-unstable> Job completed: /build/client_extop_layernorm-gfx942-294612.o
hipblaslt-6.5-unstable> Job completed: clients/CMakeFiles/hipblaslt-bench-extop-layernorm.dir/bench/src/client_extop_layernorm.cpp.o
hipblaslt-6.5-unstable> [203/224] Building device libraries to /build/source/projects/hipblaslt/build/Tensile ...
hipblaslt-6.5-unstable>
hipblaslt-6.5-unstable> ################################################################################
hipblaslt-6.5-unstable> # Tensile Create Library
hipblaslt-6.5-unstable> Capability         gfx942 gfx908 gfx1100 gfx1200 gfx90a gfx1151 gfx1101 gfx1201
hipblaslt-6.5-unstable> HasMFMA_bf16_1k    1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasAddLshl         1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasAtomicAdd       1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasBF16CVT         -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasDirectToLds     1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasDirectToLdsx4   -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasExplicitCO      1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasExplicitNC      -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> HasGLCModifier     -      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> HasLDSTr           -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasLshlOr          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasMFMA            1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasMUBUFConst      1      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> HasNTModifier      1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasNewBarrier      -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> HasSCMPK           1      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> HasSMFMA           1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasSMulHi          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasWMMA            -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> MaxDscnt           -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> MaxKmcnt           -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> MaxLgkmcnt         1      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> MaxLoadcnt         -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> MaxStorecnt        -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> MaxVmcnt           1      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> MaxVscnt           -      -      1       -       -      1       1       -
hipblaslt-6.5-unstable> SeparateLGKMcnt    -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> SeparateVMcnt      -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> SeparateVscnt      -      -      1       -       -      1       1       -
hipblaslt-6.5-unstable> SupportedISA       1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> SupportedSource    1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasWMMA_V1         -      -      1       -       -      1       1       -
hipblaslt-6.5-unstable> HasWMMA_V2         -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> s_delay_alu        -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> v_prng_b32         -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_mov_b64          1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasMFMA_b8         1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_dot2_f32_bf16    -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> v_dot2c_f32_bf16   -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasMFMA_explictB   1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> Hascvtfp8_f16      -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_dot2_f32_f16     1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_dot2c_f32_f16    1      1      1       -       1      1       1       -
hipblaslt-6.5-unstable> v_fma_f16          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_fmac_f16         -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_mac_f16          1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> v_pk_fma_f16       1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_pk_fmac_f16      -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_fma_f32          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_fma_mix_f32      1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_fmac_f32         1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_mac_f32          -      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> v_mad_mix_f32      -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_pk_add_f32       1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> v_pk_mul_f32       1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasMFMA_f64        1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> v_fma_f64          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasMFMA_f8         1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasMFMA_f8f6f4     -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> Hascvtf16_fp8      -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> VOP3v_dot4_i32_i8  1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> v_dot4_i32_i8      -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> v_dot4c_i32_i8     1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasMFMA_xf32       1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> ArchAccUnifiedRegs 1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> CMPXWritesSGPR     1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> CrosslaneWait      1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> DSLow16NotPreserve -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> DeviceLDS          1      1      1       1       1      1       1       1
hipblaslt-6.5-unstable> HasAccCD           1      -      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasEccHalf         1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> HasF32XEmulation   -      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> HasFP8_OCP         -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> HasSchedMode       -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> HasWave32          -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> NoSDWA             -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> SDWAWait           1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> TransOpWait        1      -      -       -       -      -       -       -
hipblaslt-6.5-unstable> VOP3ByteSel        -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> VgprBank           -      -      1       1       -      1       1       1
hipblaslt-6.5-unstable> Waitcnt0Disabled   1      1      -       -       1      -       -       -
hipblaslt-6.5-unstable> WorkGroupIdFromTTM -      -      -       1       -      -       -       1
hipblaslt-6.5-unstable> # Found hipcc version 6.4.43484-9999
hipblaslt-6.5-unstable> ROCm 6.4.43484 Component path: /nix/store/9ais8l1ld6dgywsg9is3nxjj0xnayyh6-clr-6.4.3/bin/amdclang++ version: 19.0.0
hipblaslt-6.5-unstable> ROCm 6.4.43484 Component path: /nix/store/9ais8l1ld6dgywsg9is3nxjj0xnayyh6-clr-6.4.3/bin/clang-offload-bundler version: 19.0.0
hipblaslt-6.5-unstable> # LogicFilter:       /build/source/projects/hipblaslt/library/**/*.yaml
hipblaslt-6.5-unstable> # Experimental:      False
hipblaslt-6.5-unstable> # Archs: gfx942 ,gfx908 ,gfx1100 ,gfx1200 ,gfx90a ,gfx1151 ,gfx1101 ,gfx1201
hipblaslt-6.5-unstable> # LibraryLogicFiles: 1502
hipblaslt-6.5-unstable> Loading Logics...: Launching 16 threads...
hipblaslt-6.5-unstable> Loading Logics...: Done. (0.0 secs elapsed)
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /dev/shm/joblib_memmapping_folder_76843_7c44d26f5e2542f983c53daa5c414049_97cb38e4e6dd4fca85b8d6a9942e44f2 for automatic cleanup: unknown resource type folder
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-jpynrmyo for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-xatgk6f1 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-9rb346o_ for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-lye4n60z for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-ovto6efw for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-14cl8ve4 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /dev/shm/joblib_memmapping_folder_76843_7c44d26f5e2542f983c53daa5c414049_462535452715444d9e34747c75a83245 for automatic cleanup: unknown resource type folder
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-wvfsxr2a for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-9q9kugkp for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-sef5pojv for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-ejium5my for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-ixsbqnc7 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-mnaed1i2 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-w25ldf4u for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-eqk05o9x for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-m11i7sw8 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-jdw81pan for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-vq0egmc5 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-eknr_49v for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-lg8mqkgs for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-6s20jvoq for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-2eiam2k8 for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Traceback (most recent call last):
hipblaslt-6.5-unstable>   File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/resource_tracker.py", line 295, in main
hipblaslt-6.5-unstable>     raise ValueError(
hipblaslt-6.5-unstable>         f'Cannot register {name} for automatic cleanup: '
hipblaslt-6.5-unstable>         f'unknown resource type {rtype}')
hipblaslt-6.5-unstable> ValueError: Cannot register /loky-76843-prgh_ghr for automatic cleanup: unknown resource type semlock
hipblaslt-6.5-unstable> Tensile::WARNING: Version = /build/source/projects/hipblaslt/library/src/amd_detail/rocblaslt/src/Tensile/Logic/asm_full/aquavanjaram/gfx942/Equality/aquavanjaram_Cijk_Alik_Bljk_B8F8NBS_BH_BiasSB_HAS_SAB_SAV_UserArgs.yaml in library logic file 4.33.0 does not match Tensile version = 5.0.0
hipblaslt-6.5-unstable> Tensile::WARNING: Version = /build/source/projects/hipblaslt/library/src/amd_detail/rocblaslt/src/Tensile/Logic/asm_full/aquavanjaram/gfx942/GridBased/aquavanjaram_Cijk_Alik_Bljk_BBS_STA_BH_UserArgs.yaml in library logic file 4.33.0 does not match Tensile version = 5.0.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251006.8913c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32pre20250919_07b96c1d`
 - nixpkgs: `/nix/store/pjb949sp1v88kps52d0bkvq00phmdzsz-source`

### Notify maintainers

@Flakebi @GZGavinZhao @LunNova @mschwaig
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449880
