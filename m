From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-config-6.18-rc1
Date: Sat, 18 Oct 2025 15:16:53 +0000
Message-ID: <453251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453251
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Upgrade to testing kernel

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/16lkmk68ixn9g8w6vi88hxlza3d7rwvj-linux-config-6.18-rc1.drv'.
       Reason: builder failed with exit code 255.
       Output paths:
         /nix/store/mzwc9ija2s9vn8lggpzncjwbfbl1p8zs-linux-config-6.18-rc1
       Last 25 log lines:
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       >
       > Error in reading or end of file.
       For full logs, run:
         nix log /nix/store/16lkmk68ixn9g8w6vi88hxlza3d7rwvj-linux-config-6.18-rc1.drv
error: Cannot build '/nix/store/sln3icf5w9gvhawqijj2dkggj6cyh9nz-linux-6.18-rc1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/34s9gswqhskr69dva6spqzm038kd9pfc-linux-6.18-rc1-modules
         /nix/store/ixmxak5017pbsa41bw5gf1w2lh006bj3-linux-6.18-rc1
         /nix/store/sj7zgd2rw2h0vzdnrws5xr85has16ban-linux-6.18-rc1-dev
error: Cannot build '/nix/store/sln3icf5w9gvhawqijj2dkggj6cyh9nz-linux-6.18-rc1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/34s9gswqhskr69dva6spqzm038kd9pfc-linux-6.18-rc1-modules
         /nix/store/ixmxak5017pbsa41bw5gf1w2lh006bj3-linux-6.18-rc1
         /nix/store/sj7zgd2rw2h0vzdnrws5xr85has16ban-linux-6.18-rc1-dev
error: Cannot build '/nix/store/sln3icf5w9gvhawqijj2dkggj6cyh9nz-linux-6.18-rc1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/34s9gswqhskr69dva6spqzm038kd9pfc-linux-6.18-rc1-modules
         /nix/store/ixmxak5017pbsa41bw5gf1w2lh006bj3-linux-6.18-rc1
         /nix/store/sj7zgd2rw2h0vzdnrws5xr85has16ban-linux-6.18-rc1-dev
error: Cannot build '/nix/store/02h4gfwz6lf1g30h79vdj6yd48s6z1v6-nixos-system-Karimihub-25.11.20251018.b6e43a6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ml944bmkvdqijcll9yjbrychyhrrip4x-nixos-system-Karimihub-25.11.20251018.b6e43a6
Traceback (most recent call last):
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 358, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 316, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 305, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<9 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 172, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 87, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/2kv1wg01za3sfzkpskhacjngc2yq5wj1-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos?submodules=1#nixosConfigurations."default".config.system.build.toplevel', '-v', '--no-link']' returned non-zero exit status 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250915.95c7934`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wr4mmkfyc7wn7lj1nz2h648wxww85fh1-source`

### Notify maintainers

@TredwellGit @k900 @ma27 @nequissimus @qyliss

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
GitHub: https://github.com/NixOS/nixpkgs/issues/453251
