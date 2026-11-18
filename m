From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 04:21:31 +0000
Message-ID: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump all binary jetbrains IDEs to latest at the time of writing (mostly 2026.2.x -> 2026.3.x)
I'm currently waiting for nixpkgs-review to run

Particular interest is bumping Rider to 2026.3.x, which adds support for .NET 11/C# 13.

Output of ./pkgs/applications/editors/jetbrains/updater/main.py --no-src
<pre>
[i] running jetbrains updater with: UpdaterConfig(nixpkgs_root=PosixPath('/home/Rory/git/nixpkgs'), jetbrains_root=PosixPath('/home/Rory/git/nixpkgs/pkgs/applications/editors/jetbrains'), ide=None, old_version=None, no_bin=False, no_src=True, no_maven_deps=False, dry_run=False)
[.] found IDEs to update: clion, datagrip, dataspell, goland, intellij-idea, intellij-idea-oss, jetbrains-gateway, jetbrains-mps, phpstorm, pycharm, pycharm-oss, rider, ruby-mine, rust-rover, webstorm
[@] updating IDE clion
[-] Checking for updates from https://www.jetbrains.com/updates/updates.xml
[.] Downloading sha256 for https://download.jetbrains.com/cpp/CLion-2026.3.0.1.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/cpp/CLion-2026.3.0.1-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/cpp/CLion-2026.3.0.1-aarch64.dmg
[@] updating IDE datagrip
[.] Downloading sha256 for https://download.jetbrains.com/datagrip/datagrip-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/datagrip/datagrip-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/datagrip/datagrip-2026.3-aarch64.dmg
[@] updating IDE dataspell
[.] Downloading sha256 for https://download.jetbrains.com/python/dataspell-2026.1.3.1.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/python/dataspell-2026.1.3.1-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/python/dataspell-2026.1.3.1-aarch64.dmg
[@] updating IDE goland
[.] Downloading sha256 for https://download.jetbrains.com/go/goland-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/go/goland-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/go/goland-2026.3-aarch64.dmg
[@] updating IDE intellij-idea
[.] Downloading sha256 for https://download.jetbrains.com/idea/ideaIU-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/idea/ideaIU-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/idea/ideaIU-2026.3-aarch64.dmg
[!] skipping intellij-idea-oss, due to --no-src
[@] updating IDE jetbrains-gateway
[.] Downloading sha256 for https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.3-aarch64.dmg
[@] updating IDE jetbrains-mps
[.] Downloading sha256 for https://download.jetbrains.com/mps/2026.2/MPS-2026.2.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/mps/2026.2/MPS-2026.2.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/mps/2026.2/MPS-2026.2-macos-aarch64.dmg
[@] updating IDE phpstorm
[.] Downloading sha256 for https://download.jetbrains.com/webide/PhpStorm-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/webide/PhpStorm-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/webide/PhpStorm-2026.3-aarch64.dmg
[@] updating IDE pycharm
[.] Downloading sha256 for https://download.jetbrains.com/python/pycharm-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/python/pycharm-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/python/pycharm-2026.3-aarch64.dmg
[!] skipping pycharm-oss, due to --no-src
[@] updating IDE rider
[.] Downloading sha256 for https://download.jetbrains.com/rider/JetBrains.Rider-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/rider/JetBrains.Rider-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/rider/JetBrains.Rider-2026.3-aarch64.dmg
[@] updating IDE ruby-mine
[.] Downloading sha256 for https://download.jetbrains.com/ruby/RubyMine-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/ruby/RubyMine-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/ruby/RubyMine-2026.3-aarch64.dmg
[@] updating IDE rust-rover
[.] Downloading sha256 for https://download.jetbrains.com/rustrover/RustRover-2026.3.1.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/rustrover/RustRover-2026.3.1-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/rustrover/RustRover-2026.3.1-aarch64.dmg
[@] updating IDE webstorm
[.] Downloading sha256 for https://download.jetbrains.com/webstorm/WebStorm-2026.3.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/webstorm/WebStorm-2026.3-aarch64.tar.gz
[.] Downloading sha256 for https://download.jetbrains.com/webstorm/WebStorm-2026.3-aarch64.dmg
</pre>

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (SOT: rider, clion broken on auto-patchelf)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589747
base-commit: f9e03ef8562c6b2aa7dd4961fcd71997874cfbe1
