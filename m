From: "CouldBeMathijs" <CouldBeMathijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: musescore
Date: Sat, 25 Oct 2025 06:40:14 +0000
Message-ID: <455468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455468
X-GitHub-Login: CouldBeMathijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Add musescore to configuration.nix or run `nix-shell -p musescore`
- Observe the build failing

Please note that hydra seems to be fine in building 4.6.3, but this has not yet landed in unstable, and I am not familiar with hydra so don't know how to verify whether or not 4.6.2 did fail.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
CMake Generate step failed.  Build files cannot be regenerated correctly.
error: builder for '/nix/store/c1x4g1hy8j542yr9xxphhlb7f6n7jdyx-musescore-4.6.2.drv' failed with exit code 1;
       last 25 log lines:
       >
       > -- Configuring done (2.9s)
       > CMake Error at src/framework/dockwindow/thirdparty/KDDockWidgets/src/CMakeLists.txt:298 (target_link_libraries):
       >   Target "kddockwidgets" links to:
       >
       >     Qt6::GuiPrivate
       >
       >   but the target was not found.  Possible reasons include:
       >
       >     * There is a typo in the target name.
       >     * A find_package call is missing for an IMPORTED target.
       >     * An ALIAS target is missing.
       >
       >
       >
       > -- Generating done (0.6s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/c1x4g1hy8j542yr9xxphhlb7f6n7jdyx-musescore-4.6.2.drv'.
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mathijs/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mathijs/.nix-profile/etc/xdg/nix/nix.conf:/home/mathijs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/mathijs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mathijs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7fsgqrszz630k8dyb64hmb9c8dxqi4mg-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sja6jggc51h6cgq6iqffrjykh2lx6hw1-lix-2.93.3/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

### Notify maintainers

@vandenoever @doronbehar @orivej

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455468
