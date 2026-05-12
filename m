From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.xcode: add 26.5
Date: Tue, 12 May 2026 02:49:23 +0000
Message-ID: <519228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519228
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<table role="table">
<thead>
<tr>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_5`</th>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_5_Apple_silicon`</th>
</tr>
</thead>
<tbody>
<tr>
<td>
<pre>
`/nix/store/gfsywvy12z4ra6rg35v9znrgzr886dhv-Xcode.app`
</pre>
</td>
<td>
<pre>
`/nix/store/a3m8hghl5c985dl5gn9hj3m5nrllgk94-Xcode.app`
</pre>
</td>
</tr>
<tr>
<td>
https://github.com/user-attachments/assets/f0318b13-4f4c-4330-8cb9-98830d44ba44
</td>
<td>
https://github.com/user-attachments/assets/4bf7dc6f-d599-439a-973d-ca47e6e050e9
</td>
</tr>
</tbody>
</table>

https://github.com/user-attachments/assets/44e1649d-e54d-4936-b96e-f97b57ddebca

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519228
base-commit: f2a2a7b135b71cacb16fdb37e3efed05943f6a20
