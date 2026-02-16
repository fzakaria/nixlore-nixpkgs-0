From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] msbuild-structured-log-viewer: fix darwin build
Date: Mon, 16 Feb 2026 14:01:43 +0000
Message-ID: <491047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491047
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  StructuredLogViewer.Core -> /nix/var/nix/builds/nix-96393-2807755797/source/bin/StructuredLogViewer.Core/Release/netstandard2.0/StructuredLogViewer.Core.dll
/nix/var/nix/builds/nix-96393-2807755797/nuget.c4FftL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The "AvaloniaStatsTask" task failed unexpectedly. [/nix/var/nix/builds/nix-96393-2807755797/source/src/StructuredLogViewer.Avalonia/StructuredLogViewer.Avalonia.csproj]
/nix/var/nix/builds/nix-96393-2807755797/nuget.c4FftL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path '/var/empty/Library' is denied. [/nix/var/nix/builds/nix-96393-2807755797/source/src/StructuredLogViewer.Avalonia/StructuredLogViewer.Avalonia.csproj]
/nix/var/nix/builds/nix-96393-2807755797/nuget.c4FftL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---> System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-96393-2807755797/source/src/StructuredLogViewer.Avalonia/StructuredLogViewer.Avalonia.csproj]
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491047
base-commit: fe8c935d2f946e26d11082a52f1ce21d7add51f6
