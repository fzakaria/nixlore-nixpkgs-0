From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] splice: inherit commonly used functions to global scope
Date: Sat, 14 Nov 2026 00:02:46 +0000
Message-ID: <587900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587900
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

For `pkgs.firefox`
```
  metric                  before       after  change
attrset
  lookups                300,451     298,982   -0.49%
  merge copies         7,344,915   7,345,076   +0.00%
  set elements        10,675,363  10,675,563   +0.00%
  sets made              282,412     282,413   +0.00%
list
  list elements          555,906     555,909   +0.00%
parser
  expressions            240,874     240,869   -0.00%
calls
  env elements         1,399,967   1,400,202   +0.02%
  envs made              762,620     762,621   +0.00%
  function calls         645,588     645,589   +0.00%
  symbols                 49,798      49,799   +0.00%
  thunks avoided       1,181,797   1,181,816   +0.00%
  thunks made          1,560,190   1,560,407   +0.01%
  values made          3,776,890   3,777,150   +0.01%
memory
  envs                  16.5 MiB    16.5 MiB   +0.01%
  gc total allocated   270.6 MiB   270.5 MiB   -0.04%
  lists                  4.2 MiB     4.2 MiB   +0.00%
  sets                 169.4 MiB   169.4 MiB   +0.00%
  symbols              534.7 KiB   534.7 KiB   +0.00%
  values                57.6 MiB    57.6 MiB   +0.01%
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587900
base-commit: 572cdaf10c1fd9dcf2076575af81c88165a40aa1
