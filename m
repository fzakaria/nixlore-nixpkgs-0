From: "mhdask" <mhdask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] infrahub: init at 1.11.0
Date: Sun, 30 Aug 2026 19:19:40 +0000
Message-ID: <558140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558140
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the actual Infrahub application

 Depends on the following PRs, which need to merge first:

  - #558131 — python3Packages.infrahub-sdk: init at 1.23.1
  - #558067 — python3Packages.neo4j-rust-ext: init at 6.3.0.0
  - #558061 — python3Packages.opentelemetry-instrumentation-aio-pika: init at 0.64b0
  - #558058 — python3Packages.prefect-redis: init at 0.2.11
  - #558052 — python3Packages.ariadne-codegen: init at 0.19.0
  - #558051 — python3Packages.starlette-exporter: init at 0.23.0
  - #558050 — python3Packages.lunr: init at 0.8.0
  - #558049 — python3Packages.fastapi-storages: init at 0.5.0
  - #558048 — python3Packages.fast-depends: init at 3.0.7
  - #558047 — python3Packages.cachetools-async: init at 0.0.5
  - #558043 — python3Packages.asgi-correlation-id: init at 5.0.1
  - #558027 — python3Packages.aiodataloader: init
  - #557968 — python3Packages.aiormq: 6.9.2 -> 7.0.0 (+ cascaded aio-pika bump)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558140
base-commit: 3557cdb6b9bdc137f55f4c546bc1c235c55510fa
