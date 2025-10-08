From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taskwarrior2
Date: Wed, 08 Oct 2025 08:57:25 +0000
Message-ID: <449826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449826
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`$ nix-shell -p taskwarrior2` is enough

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/search?query=taskwarrior2 results in a HTTP500, logs below

### Relevant log output
```console
this derivation will be built:
  /nix/store/6azd6cbljia23vd7d0z5qj6kidqw98p1-taskwarrior-2.6.2.drv
building '/nix/store/6azd6cbljia23vd7d0z5qj6kidqw98p1-taskwarrior-2.6.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/89n9bxi54vmd38sspwjaz9ic13sx1xh2-source
source root is source
Running phase: patchPhase
substituteStream() in derivation taskwarrior-2.6.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/commands/CmdNews.cpp')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/doc/task -DCMAKE_INSTALL_INFODIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/6azd6cbljia23vd7d0z5qj6kidqw98p1-taskwarrior-2.6.2.drv' failed with exit code 1;
       last 19 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/89n9bxi54vmd38sspwjaz9ic13sx1xh2-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation taskwarrior-2.6.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/commands/CmdNews.cpp')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/doc/task -DCMAKE_INSTALL_INFODIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/igwi039mbvzl9dkcccgz5slhj9yx48ir-taskwarrior-2.6.2
       > CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.5 has been removed from CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix-store -l /nix/store/6azd6cbljia23vd7d0z5qj6kidqw98p1-taskwarrior-2.6.2.drv
```
### Additional context

Hydra's search yields for "https://hydra.nixos.org/search?query=taskwarrior2"
```
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%taskwarrior2%', 2='10'] at /nix/store/869js2rgzz9l8szbmsj66ywqd99hbw1b-hydra-0.1.20250913.274027e/libexec/hydra/lib/Hydra/Controller/Root.pm line 545
```
### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.48+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels($USER): `"home-manager, nixgl, nixpkgs-23.11, unstable"`
 - nixpkgs: `/nix/store/wi0s06vms5xgzl078xrmvir5h30r1ql9-nixpkgs/nixpkgs`

### Notify maintainers

@MarcWeber @oxalica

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449826
