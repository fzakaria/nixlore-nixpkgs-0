From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eduvpn
Date: Fri, 14 Nov 2025 10:48:37 +0000
Message-ID: <461536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461536
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I  updated to the latest version and rebuilt.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313145333

### Relevant log output
```console
building the system configuration...
error: Cannot build '/nix/store/2ci424nbnccxbg9ypsqjy6n3vd96v6hv-eduvpn-client-4.5.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bhjw1bzd9qb7zfdjz7kh24ala50v67zl-eduvpn-client-4.5.1
         /nix/store/iavsrngq2vjc64y3v91gpxrshdw6lm5a-eduvpn-client-4.5.1-dist
       Last 25 log lines:
       > adding 'eduvpn/data/share/locale/de_DE/LC_MESSAGES/eduVPN.po'
       > adding 'eduvpn/data/share/locale/es_LA/LC_MESSAGES/eduVPN.mo'
       > adding 'eduvpn/data/share/locale/es_LA/LC_MESSAGES/eduVPN.po'
       > adding 'eduvpn/ui/__init__.py'
       > adding 'eduvpn/ui/__main__.py'
       > adding 'eduvpn/ui/app.py'
       > adding 'eduvpn/ui/search.py'
       > adding 'eduvpn/ui/stats.py'
       > adding 'eduvpn/ui/ui.py'
       > adding 'eduvpn/ui/utils.py'
       > adding 'eduvpn_client-4.5.1.dist-info/licenses/LICENSE'
       > adding 'eduvpn_client-4.5.1.dist-info/licenses/LICENSE.spdx'
       > adding 'eduvpn_client-4.5.1.dist-info/METADATA'
       > adding 'eduvpn_client-4.5.1.dist-info/WHEEL'
       > adding 'eduvpn_client-4.5.1.dist-info/entry_points.txt'
       > adding 'eduvpn_client-4.5.1.dist-info/top_level.txt'
       > adding 'eduvpn_client-4.5.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built eduvpn_client-4.5.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for eduvpn_client-4.5.1-py3-none-any.whl
       >   - pygobject<=3.50.0,>=3.38.0 not satisfied by version 3.54.3
       For full logs, run:
         nix log /nix/store/2ci424nbnccxbg9ypsqjy6n3vd96v6hv-eduvpn-client-4.5.1.drv
error: Cannot build '/nix/store/y011qwh8lr4ci44pyis09vqqz4s48y8p-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/adpp1zv3kprmpal7rn1gjdfdm6gsbzml-system-path
error: Cannot build '/nix/store/d2qvnblcj9cx23y6n6k2wwvfa8i6bhzq-nixos-system-nixos-25.11.20251112.c5ae371.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p276fp5y0hkrfgyx9qm9gsdm1h98wgis-nixos-system-nixos-25.11.20251112.c5ae371
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link --show-trace' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

@benneti @jwijenbergh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461536
