From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant-custom-lovelace-modules.fold-entity-row: init at 2.3.2
Date: Tue, 23 Jun 2026 22:27:27 +0000
Message-ID: <534753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534753
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is needed for this error.
```
> [!] Error: Cannot find package '@babel/core' imported from /build/source/node_modules/@rollup/plugin-babel/dist/es/index.js
>     at Object.getPackageJSONURL (node:internal/modules/package_json_reader:301:9)
>     at packageResolve (node:internal/modules/esm/resolve:764:81)
>     at moduleResolve (node:internal/modules/esm/resolve:855:18)
>     at defaultResolve (node:internal/modules/esm/resolve:988:11)
>     at ModuleLoader.#cachedDefaultResolve (node:internal/modules/esm/loader:697:20)
>     at ModuleLoader.#resolveAndMaybeBlockOnLoaderThread (node:internal/modules/esm/loader:714:38)
>     at ModuleLoader.resolveSync (node:internal/modules/esm/loader:746:52)
>     at ModuleLoader.#resolve (node:internal/modules/esm/loader:679:17)
>     at ModuleLoader.getOrCreateModuleJob (node:internal/modules/esm/loader:599:35)
>     at ModuleJob.syncLink (node:internal/modules/esm/module_job:162:33)
```
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/534753
base-commit: d49702903bbc1df3a9a0a814c3bb7b78f1697efe
