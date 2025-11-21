From: "MOIS3Y" <MOIS3Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.django-typer: init at 4.1.1
Date: Fri, 21 Nov 2025 06:22:14 +0000
Message-ID: <463651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463651
X-GitHub-Login: MOIS3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`django-typer`: A Django integration for `Typer` that allows using static typing to define CLI interfaces for Django management commands. Provides a `TyperCommand` class that maps Typer's interface onto Django's familiar class-based command system,
serving as a drop-in replacement for `BaseCommand`.

Homepage: [django-typer](https://django-typer.readthedocs.io/)

#### Additional testing performed:

- [x]  Code formatting applied: nix fmt
- [x]  Package builds successfully: `nix-build -A python3Packages.django-typer --check`
- [x]  Python module imports correctly and version matches: `python3Packages.django-typer v3.3.2`
```console
nix-shell -I nixpkgs=. -p python3Packages.django-typer --run "python -c '
import django_typer
print(\"Package:\", django_typer.__name__)
print(\"Version:\", getattr(django_typer, \"__version__\", \"not specified\"))
print(\"File:\", django_typer.__file__)
'"
Package: django_typer
Version: 3.3.2
File: /nix/store/gcgibbfzfyq6ma2rq9apa7660vn6ks8v-python3.13-django-typer-3.3.2/lib/python3.13/site-packages/django_typer/__init__.py
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/463651
base-commit: 3a740d481af408c8a587d626516e1a96e80d0375
