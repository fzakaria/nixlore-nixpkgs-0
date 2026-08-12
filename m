From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 11:59:03 +0000
Message-ID: <548582.c5266506577@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#issuecomment-5266506577
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` output:
```
--------- Impacted packages on 'x86_64-linux' ---------
10 packages updated:
brutalmaze ceph ceph ceph ceph-csi napari python3.11-macs2 python3.12-spoolman qemu samba

$ nix-eval-jobs --workers 1 --max-memory-size 4096 --no-instantiate --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/root/.cache/nixpkgs-review/rev-df3c699b48f192a8d818e5093f90597b842d6a07/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3528338-2582558607/tmp_y9qktov' --no-allow-import-from-derivation --expr '(import /nix/store/bijz9qj37mp2l8n3vkijlvmnzgy10lrc-nixpkgs-review-3.9.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/nix-shell-3528338-2582558607/tmpd1e1nkvc; })' --apply 'd: { inherit (d) exists broken; }'
warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
waiting for exclusive access to the Nix store...
$ nix build --file /nix/store/bijz9qj37mp2l8n3vkijlvmnzgy10lrc-nixpkgs-review-3.9.0/lib/python3.14/site-packages/nixpkgs_review/nix/review-shell.nix --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/root/.cache/nixpkgs-review/rev-df3c699b48f192a8d818e5093f90597b842d6a07/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3528338-2582558607/tmp_y9qktov' --no-allow-import-from-derivation --no-link --keep-going --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /root/.cache/nixpkgs-review/rev-df3c699b48f192a8d818e5093f90597b842d6a07/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3528338-2582558607/tmpa4ajtr8x.nix --argstr attrs-path /root/.cache/nixpkgs-review/rev-df3c699b48f192a8d818e5093f90597b842d6a07/attrs.nix
warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
error: Cannot build '/nix/store/93k3504vws7qc2nfg0yj350w2w8kxgck-python3.11-numpy-2.5.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gn200h8szl3snibwcs15bjl3iqxyb09q-python3.11-numpy-2.5.1
         /nix/store/hp2bhc40vz8addsc3nkyjxy3ffsmkv6l-python3.11-numpy-2.5.1-dist
       Last 25 log lines:
       >   Enabled targets: AVX512_SPR, X86_V4, baseline
       > WARNING: Project targets '>=1.8.3' but uses feature deprecated since '1.3.0': Source file src/umath/svml/linux/avx512/svml_z0_acos_d_la.s in the 'objects' kwarg is not an object..
       > Generating multi-targets for "_simd.dispatch.h"
       >   Enabled targets: X86_V2, X86_V3, X86_V4, baseline
       > Build targets in project: 110
       > WARNING: Deprecated features used:
       >  * 0.60.0: {'install_subdir with empty directory'}
       >  * 1.3.0: {'Source file src/umath/svml/linux/avx512/svml_z0_acos_d_la.s in the 'objects' kwarg is not an object.'}
       >
       > NumPy 2.5.1
       >
       >   User defined options
       >     Native files: /build/source/build/meson-python-native-file.ini
       >     b_ndebug    : if-release
       >     b_vscrt     : md
       >     buildtype   : release
       >     cpu-baseline: none
       >     use-ilp64   : false
       >
       > Found ninja-1.13.2 at /nix/store/vj0z9ncypj0qcp8jdcri68dls27inzm6-ninja-1.13.2/bin/ninja
       >
       > meson-python: error: The package requires Python version >=3.12, running on 3.11.15
       >
       > TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/93k3504vws7qc2nfg0yj350w2w8kxgck-python3.11-numpy-2.5.1.drv
error: Cannot build '/nix/store/frlxgzvcya8pwmryswj6lvjh2kcs8s5n-python3.11-macs2-2.2.9.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j3dh4nsik4x7zbbm6495hd9k1fxk02gz-python3.11-macs2-2.2.9.1
         /nix/store/ygbj23k10702k7p97qq7216zg61j9dhy-python3.11-macs2-2.2.9.1-dist
error: Cannot build '/nix/store/wcsy5sw1k9gv84r4v5d3l6s59d03y6pb-python3.12-inline-snapshot-0.34.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1chz9kazxrczj6sv0pzc6gjs1jvccmvm-python3.12-inline-snapshot-0.34.2-dist
         /nix/store/mm97sxai6kd1k6fcmsiglibqy1q1klai-python3.12-inline-snapshot-0.34.2
       Last 25 log lines:
       >             ["--inline-snapshot=create"],
       >             changed_files=snapshot(
       >                 {
       >                     "test_a.py": """\
       >     from inline_snapshot import snapshot
       >     def test_a():
       >         assert 1+1 == snapshot(2)
       >         assert 1+5 == snapshot(2)
       >     """
       >                 }
       >             ),
       >             returncode=1,
       >             outcomes={"passed": 1, "errors": 1},
       >         )
       >     ```
       >
       >     ## API
       >     ::: inline_snapshot.testing.Example
       >         options:
       >           heading_level: 3
       >           show_root_heading: true
       >           show_root_full_path: false
       >           show_source: false
       >           annotations_path: brief
       > ====== 3 failed, 1402 passed, 7 skipped, 32 warnings in 213.60s (0:03:33) ======
       For full logs, run:
         nix log /nix/store/wcsy5sw1k9gv84r4v5d3l6s59d03y6pb-python3.12-inline-snapshot-0.34.2.drv
error: Cannot build '/nix/store/bh5q41az6k86al5gmrz4gkc7dhsf3b1x-python3.12-openai-2.41.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ingr1klalbkryzsnvhf24qxcd9483kvn-python3.12-openai-2.41.1
         /nix/store/ip6ia2pdivga3zxk3dfyah9x1fl22r5r-python3.12-openai-2.41.1-dist
error: Cannot build '/nix/store/xj0f9007d5pn8npzl6grpi3lh1g9phdg-python3.12-rich-toolkit-0.20.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0z6ampbk0vav96rxh5fdhxr5jvc2l1p2-python3.12-rich-toolkit-0.20.1-dist
         /nix/store/9qi2k8f2kkb2xbm2x2qlfbg45kqnrhsv-python3.12-rich-toolkit-0.20.1
error: Cannot build '/nix/store/1s2djnh99mx1gcmn39bygg5na5cms01c-python3.12-fastapi-cli-0.0.24.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ckkalp17jc3dii44v674cz5sylv7kryh-python3.12-fastapi-cli-0.0.24-dist
         /nix/store/i2aaglbm6i0wlqvwjhnr2glfwls8mzj6-python3.12-fastapi-cli-0.0.24
error: Cannot build '/nix/store/n7cba45g0p7zd41ng0aiar4mz4ijq4kn-python3.12-sqlframe-3.46.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fl9z1h2c8r1fyv1rhbb84d6kivfs262z-python3.12-sqlframe-3.46.2
         /nix/store/sd5k7jgs6yvj696gx5frilbh2l56w276-python3.12-sqlframe-3.46.2-dist
error: Cannot build '/nix/store/vcb1i9k5brp7j6x3zn9w06afw2l5sj5w-python3.12-fastapi-0.139.0.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/j7n805hla4jli3f2s409wqm9nsjkrcdv-python3.12-fastapi-0.139.0-dist
         /nix/store/mrhzrbnhw1wq634jv739lvxznwg3gfi7-python3.12-fastapi-0.139.0
error: Cannot build '/nix/store/x0w8nv82jsq5akh9qngwbags65plykx7-python3.12-narwhals-2.23.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1w5jjkp5dqlx7rsx6ynmyxa7h9ddfsr4-python3.12-narwhals-2.23.0
         /nix/store/rqg348mlb8q078hcra543mbabna2im1f-python3.12-narwhals-2.23.0-dist
error: Cannot build '/nix/store/h6naqbx26ffs0wxl991f1wvdyqz6vq0c-python3.12-bokeh-3.8.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3bwlgk3rq9grs5nn5bx18ajjm6h2bmhg-python3.12-bokeh-3.8.2
         /nix/store/yxp17dxb2s0282qbrgjcrd4kw9r93m2k-python3.12-bokeh-3.8.2-dist
error: Cannot build '/nix/store/1ab7pdlbz26slnw6ybvxc3wn7pi1p1r6-python3.12-hishel-0.1.5.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/g433kxcm42jl4mkxcibsbvn80gva3y7s-python3.12-hishel-0.1.5-dist
         /nix/store/xs0c6m0pqrgnqx2zj39qapgny24jsvak-python3.12-hishel-0.1.5
error: Cannot build '/nix/store/kaprir2xkrbsw795040d58pw518s9dkg-python3.12-spoolman-0.23.1.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/71p7dlx40qiy08d9dydifm7akrps2f2q-python3.12-spoolman-0.23.1
         /nix/store/ajgdxv9g37xx4wpisv62z1dh5zrkqbhd-python3.12-spoolman-0.23.1-dist
error: Cannot build '/nix/store/7wbxlnqq8z8fnqczwcxy5r0sa0sb80c2-python3.12-xarray-2026.07.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4d1mkir0bdn2wil0sp6lwp5y1nj3s1cf-python3.12-xarray-2026.07.0
         /nix/store/dakzypbf57qhg9280722r946vv6rywp8-python3.12-xarray-2026.07.0-dist
error: Cannot build '/nix/store/pj4vj1p5x5zz4k0qrh1wpy29wsd9isfc-python3.12-napari-0.7.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/01snv9palwk59f53j2p4q1gj4dr30ymn-python3.12-napari-0.7.1-dist
         /nix/store/9wrbynsshy4rmp5bfw6lqyxgy5lm7kpm-python3.12-napari-0.7.1
error: Cannot build '/nix/store/kcd7skdzh4fvasdik8nxiwsm7sw07cv4-review-shell.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/8di9raay3ia5jvkh6d1la5186h931n71-review-shell
--------- Report for 'x86_64-linux' ---------
3 packages failed to build:
macs2 napari spoolman

5 packages built:
brutalmaze ceph ceph-csi qemu_full samba4Full

Logs can be found under:
/root/.cache/nixpkgs-review/rev-df3c699b48f192a8d818e5093f90597b842d6a07/logs

error: build log of '/nix/store/kaprir2xkrbsw795040d58pw518s9dkg-python3.12-spoolman-0.23.1.drv^*' is not available
error: build log of '/nix/store/pj4vj1p5x5zz4k0qrh1wpy29wsd9isfc-python3.12-napari-0.7.1.drv^*' is not available
error: build log of '/nix/store/frlxgzvcya8pwmryswj6lvjh2kcs8s5n-python3.11-macs2-2.2.9.1.drv^*' is not available
```

Seems tolearble.

I got a filestore VM test timeout though:

```
monA: must succeed: ceph config set mgr mgr/dashboard/ssl false
monA # [  169.313358] ceph-mgr[6443]: 2026-08-12T11:43:37.317+0000 7ee3cc9c5900 -1 mgr[py] Loading module diskprediction_local in main interpreter
monA: (finished: must succeed: ceph config set mgr mgr/dashboard/ssl false, in 0.79 seconds)
monA: must succeed: ceph config set mgr mgr/dashboard/server_port 8080
monA # [  169.996101] ceph-mgr[6443]: 2026-08-12T11:43:38.000+0000 7ee3cc9c5900 -1 mgr[py] Loading module osd_support in main interpreter
monA # [  170.002448] ceph-mgr[6443]: 2026-08-12T11:43:38.007+0000 7ee3cc9c5900 -1 mgr[py] Loading module smb in main interpreter
monA # [  170.502781] ceph-mgr[6443]: 2026-08-12T11:43:38.507+0000 7ee3cc9c5900 -1 mgr[py] Loading module devicehealth in main interpreter
monA # [  170.520539] ceph-mgr[6443]: 2026-08-12T11:43:38.525+0000 7ee3cc9c5900 -1 mgr[py] Loading module volumes in main interpreter
monA # [  170.668568] ceph-mgr[6443]: 2026-08-12T11:43:38.673+0000 7ee3cc9c5900 -1 mgr[py] Loading module iostat in main interpreter
monA # [  170.675085] ceph-mgr[6443]: 2026-08-12T11:43:38.679+0000 7ee3cc9c5900 -1 mgr[py] Loading module rgw in main interpreter
monA # [  170.698454] ceph-mgr[6443]: 2026-08-12T11:43:38.703+0000 7ee3cc9c5900 -1 mgr[py] Loading module localpool in main interpreter
monA # [  170.704695] ceph-mgr[6443]: 2026-08-12T11:43:38.709+0000 7ee3cc9c5900 -1 mgr[py] Loading module pg_autoscaler in main interpreter
monA # [  170.731359] ceph-mgr[6443]: 2026-08-12T11:43:38.736+0000 7ee3cc9c5900 -1 mgr[py] Loading module osd_perf_query in main interpreter
monA # [  170.741475] ceph-mgr[6443]: 2026-08-12T11:43:38.746+0000 7ee3cc9c5900 -1 mgr[py] Loading module crash in main interpreter
monA # [  170.753917] ceph-mgr[6443]: 2026-08-12T11:43:38.758+0000 7ee3cc9c5900 -1 mgr[py] Loading module mds_autoscaler in main interpreter
monA # [  170.761433] ceph-mgr[6443]: 2026-08-12T11:43:38.766+0000 7ee3cc9c5900 -1 mgr[py] Loading module k8sevents in main interpreter
monA: (finished: must succeed: ceph config set mgr mgr/dashboard/server_port 8080, in 0.83 seconds)
monA: waiting for TCP port 8080 on localhost
monA # [  172.851555] ceph-mgr[6443]: 2026-08-12T11:43:40.856+0000 7ee3cc9c5900 -1 mgr[py] Loading module balancer in main interpreter
monA # [  172.904250] ceph-mgr[6443]: 2026-08-12T11:43:40.908+0000 7ee3cc9c5900 -1 mgr[py] Loading module dashboard in main interpreter
monA # [  173.346794] ceph-mgr[6443]: Failed to import NVMeoFClient and related components: cannot import name 'NVMeoFClient' from 'dashboard.services.nvmeof_client' (/nix/store/b6z9sivf33v2hx5jyjp11n8a2q5asp87-ceph-20.2.2-lib/lib/ceph/mgr/dashboard/services/nvmeof_client.py)
monA # [  173.357932] ceph-mgr[6443]: Failed to import NVMeoFClient and related components: cannot import name 'NVMeoFClient' from 'dashboard.services.nvmeof_client' (/nix/store/b6z9sivf33v2hx5jyjp11n8a2q5asp87-ceph-20.2.2-lib/lib/ceph/mgr/dashboard/services/nvmeof_client.py)
monA # [  173.681641] ceph-mgr[6443]: 2026-08-12T11:43:41.686+0000 7ee3cc9c5900 -1 mgr[py] Loading module test_orchestrator in main interpreter
monA # [  173.698689] ceph-mgr[6443]: 2026-08-12T11:43:41.703+0000 7ee3cc9c5900 -1 mgr[py] Loading module snap_schedule in main interpreter
monA # [  173.746532] ceph-mgr[6443]: 2026-08-12T11:43:41.751+0000 7ee3cc9c5900 -1 mgr[py] Loading module telemetry in main interpreter
monA # [  173.802277] ceph-mgr[6443]: 2026-08-12T11:43:41.806+0000 7ee3cc9c5900 -1 mgr[py] Loading module orchestrator in main interpreter
monA # [  173.806239] ceph-mgr[6443]: 2026-08-12T11:43:41.806+0000 7ee3cc9c5900 -1 mgr[py] Loading module cephadm in main interpreter
monA # [  174.500732] ceph-mgr[6443]: 2026-08-12T11:43:42.504+0000 7ee3cc9c5900 -1 mgr[py] Loading module alerts in main interpreter
monA # [  174.519733] ceph-mgr[6443]: 2026-08-12T11:43:42.523+0000 7ee3cc9c5900 -1 mgr[py] Loading module rbd_support in main interpreter
monA # [  174.588483] ceph-mgr[6443]: 2026-08-12T11:43:42.591+0000 7ee3cc9c5900 -1 mgr[py] Loading module progress in main interpreter
monA # [  174.607599] ceph-mgr[6443]: 2026-08-12T11:43:42.611+0000 7ee3cc9c5900 -1 mgr[py] Loading module telegraf in main interpreter
monA # [  174.631120] ceph-mgr[6443]: 2026-08-12T11:43:42.634+0000 7ee3cc9c5900 -1 mgr[py] Loading module nfs in main interpreter
monA # [  174.685667] ceph-mgr[6443]: 2026-08-12T11:43:42.689+0000 7ee3cc9c5900 -1 mgr[py] Loading module selftest in main interpreter
monA # [  174.710258] ceph-mgr[6443]: 2026-08-12T11:43:42.713+0000 7ee3cc9c5900 -1 mgr[py] Loading module status in main interpreter
monA # [  174.728925] ceph-mgr[6443]: 2026-08-12T11:43:42.732+0000 7ee3cc9c5900 -1 mgr[py] Loading module prometheus in main interpreter
monA # [  174.780715] ceph-mgr[6443]: 2026-08-12T11:43:42.784+0000 7ee3cc9c5900 -1 mgr[py] Loading module mirroring in main interpreter
monA # [  174.843246] ceph-mgr[6443]: 2026-08-12T11:43:42.846+0000 7ee3cc9c5900 -1 mgr[py] Loading module influx in main interpreter
monA # [  174.922584] ceph-mgr[6443]: 2026-08-12T11:43:42.926+0000 7ee3cc9c5900 -1 mgr[py] Loading module stats in main interpreter
monA # [  174.947082] ceph-mgr[6443]: 2026-08-12T11:43:42.950+0000 7ee3cc9c5900 -1 mgr[py] Loading module rook in main interpreter
monA # [  175.188157] ceph-mgr[6443]: 2026-08-12T11:43:43.191+0000 7ee3cc9c5900 -1 mgr[py] Loading module insights in main interpreter
monA # [  920.952410] systemd[1]: Starting Cleanup of Temporary Directories...
monA # [  921.038344] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
monA # [  921.040330] systemd[1]: Finished Cleanup of Temporary Directories.
     !!! Traceback (most recent call last):
!!!   File "<string>", line 133, in <module>
!!!     monA.wait_for_open_port(8080)
!!!
!!! RequestedAssertionFailed: action timed out after 900.92 seconds (timeout=900)
cleanup
kill QemuMachine (pid 46)
monA # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.28 seconds)
error: Cannot build '/nix/store/hkwpn32qv5g9cpif7b7vvr52lj1m0mrk-vm-test-run-basic-single-node-ceph-cluster-deprecated-filestore.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hfsf2anq7iad3cvg202xzzz3zcr6zxi0-vm-test-run-basic-single-node-ceph-cluster-deprecated-filestore
```
