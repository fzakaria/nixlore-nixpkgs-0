From: "jpalharini" <jpalharini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gimme-aws-creds: pin okta version
Date: Wed, 25 Feb 2026 15:06:21 +0000
Message-ID: <494062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gimme-aws-creds won't build with `python313Packages.okta` on version 3.1.0. This PR pins the package on version 2.9.13 according to [`requirements.txt` on gimme-aws-creds](https://github.com/Nike-Inc/gimme-aws-creds/blob/728bef8c1afd586952027eb87d4e5a2680cc1faa/requirements.txt).

```
ImportError: cannot import name 'APIClient' from 'okta.api_client' (/nix/store/zbrhcjfr228l2xj49kbbjvwmiaz7qng1-python3.13-okta-3.1.0/lib/python3.13/site-packages/okta/api_client.py)
```

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494062
base-commit: dcb37593768850c86f7d0795f4c6998c2b270fd2
