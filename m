From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vulkan-validation-layer-1.4.350
Date: Fri, 10 Jul 2026 17:33:31 +0000
Message-ID: <540452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540452
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Switch to nix unstable or use pkgs-unstable to install the plugs
- build error

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/337091334

### Relevant log output
```console
error: Cannot build '/nix/store/rlskik9fpi31rky450vfyipsrzvz5kk9-vulkan-validation-layers-1.4.350.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/brjw5pyasrpw9pk1sjgjjh2yrhyddpr8-vulkan-validation-layers-1.4.350.0-debug
         /nix/store/liqivdra7ivdrfp85rpi4wmchjmzf10r-vulkan-validation-layers-1.4.350.0
       Last 25 log lines:
       >     command_output(['git', 'clone', self.url, '.'], self.repo_dir)
       >     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/scripts/update_deps.py", line 325, in command_output
       >     result = subprocess.run(cmd, cwd=directory, capture_output=True, text=True, errors='replace')
       >   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 555, in run
       >     with Popen(*popenargs, **kwargs) as process:
       >          ~~~~~^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1039, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                         pass_fds, cwd, env,
       >                         ^^^^^^^^^^^^^^^^^^^
       >     ...<5 lines>...
       >                         gid, gids, uid, umask,
       >                         ^^^^^^^^^^^^^^^^^^^^^^
       >                         start_new_session, process_group)
       >                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/subprocess.py", line 1990, in _execute_child
       >     raise child_exception_type(errno_num, err_msg, err_filename)
       > FileNotFoundError: [Errno 2] No such file or directory: 'git'
       > CMake Error at scripts/CMakeLists.txt:133 (message):
       >   Could not run update_deps.py which is necessary to download dependencies.
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/rlskik9fpi31rky450vfyipsrzvz5kk9-vulkan-validation-layers-1.4.350.0.drv
error: Cannot build '/nix/store/rqrf4fmr5mpaxjcrn51214nzhc6ic275-graphics-drivers.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bsnp4fvwv4xmkhxgh8jp3pnxvzz6v24r-graphics-drivers
error: Cannot build '/nix/store/6a9vpd4k8ikb90q5m7gl11avbijywpvv-steam-1.0.0.85-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yy1niz4xm70gwbr9v70il768cbab253j-steam-1.0.0.85-fhsenv-rootfs
error: Cannot build '/nix/store/l37pyh7yynwrjf9cpxl25ys7h660h4h4-steam-run-1.0.0.85-fhsenv-rootfs.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fj2l7azzzkaa5ccfdwk0vxw9ak6anizg-steam-run-1.0.0.85-fhsenv-rootfs
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/5wngakd74knbn5wv9ydh0n7ml5niw5pl-graphics-driver.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2nqnqgks4pa6dmqmsfyz7aq5k5r6gfc0-graphics-driver.conf
error: Cannot build '/nix/store/73ghpf4slzvpx2h5yh3fy94wr2gd6v3l-steam-1.0.0.85-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rkb9fpdhw30j7yr70w35dgijvcg9ydpd-steam-1.0.0.85-bwrap
error: Cannot build '/nix/store/ffkcgpw97qr6wpbdncggdfb1h209mzq5-steam-run-1.0.0.85-bwrap.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/73j7qg5pfnappyjdxiq7z4p664r02gs7-steam-run-1.0.0.85-bwrap
copying path '/nix/store/ci083vb8an16x4angvnhfhn9p2s8a2r0-python3.14-typing-inspection-0.4.2' from 'https://cache.nixos.org'...
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/nmq37qa2xhy2lfr8k41466ibl92ilrch-steam-1.0.0.85.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v0ahgny967jziggjn2s38yl9hb265xk1-steam-1.0.0.85
error: Cannot build '/nix/store/5pnc5zdwj573jghgywhy28qcr7r20lsa-steam-run-1.0.0.85.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/908c1j7nz8ya9rk5x1mpfkij1j6dfqga-steam-run-1.0.0.85
error: Cannot build '/nix/store/rb641dbaxhi6qj3l37ir6l9jfiyw3y62-tmpfiles.d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ln1vvv5z3xkzb5bcq7dg9yqy92z2l6z6-tmpfiles.d
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/61wg82vm0b6ab9fr0yjg8p6qrnsvb29r-X-Restart-Triggers-systemd-tmpfiles-resetup.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/73j5dh3hp8fapvdxj471x6ykmhvf6v5j-X-Restart-Triggers-systemd-tmpfiles-resetup
error: Cannot build '/nix/store/y1nvg0yl499nb5kfcaacn89p9dnl2gn9-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3rqnwhfhpm4akzr7100m1a121jbs4chf-etc
error: Cannot build '/nix/store/c4sfz7hixjxpi6vdlk2zlq62wlv8dgm0-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hf8w1mg76m45ficl5rgpllfhfp8dvzwv-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/hd4hj39dl22yay7ss9s96rz3l152bm9n-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k4v47n33isvyzw4n6xvh5vdf2hcffj7h-activate
error: Cannot build '/nix/store/dxiq8jk9d627ck1n7ngxzsmvd759ykh7-nixos-system-GLF-OS-26.05.20260707.0ad6f47.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h7hg8b5pagfgik8a5d30hz2gjkr913gh-nixos-system-GLF-OS-26.05.20260707.0ad6f47
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."GLF-OS".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

Our temporary fix:
```
# ============================================================
  # Correctif : vulkan-validation-layers tente un git clone au
  # build (update_deps.py) alors que le sandbox Nix n'a ni rÃ©seau
  # ni git â†’ on force -DUPDATE_DEPS=OFF pour Ã©viter le crash.
  # ============================================================
  nixpkgs.overlays = [
    (final: prev: {
      vulkan-validation-layers = prev.vulkan-validation-layers.overrideAttrs (old: {
        cmakeFlags = (old.cmakeFlags or []) ++ [
          "-DUPDATE_DEPS=OFF"
        ];
      });
    })
  ];
```
### System metadata

Not on PC right now...

### Notify maintainers

@Ralith
[Benjamin Saunders](https://github.com/Ralith) (@Ralith) <[ben.e.saunders@gmail.com](mailto:ben.e.saunders@gmail.com)>

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540452
