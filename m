From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.xcode: add 26.3
Date: Mon, 02 Mar 2026 11:57:21 +0000
Message-ID: <495808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495808
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<table role="table">
<thead>
<tr>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_3`</th>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_3_Apple_silicon`</th>
</tr>
</thead>
<tbody>
<tr>
<td>
<pre>
`/nix/store/x9hdz5mfp44i9b05sswp271jdv68r8vx-Xcode.app`
</pre>
</td>
<td>
<pre>
`/nix/store/pnrldljnlwgypmhj0d2an70jbcv2jm0w-Xcode.app`
</pre>
</td>
</tr>
<tr>
<td>
https://github.com/user-attachments/assets/61142bf7-0b12-4ef3-a2ae-5a7930223c40
</td>
<td>
https://github.com/user-attachments/assets/9b41debf-7556-4f4f-8485-18ff2dcd7eff
</td>
</tr>
</tbody>
</table>

https://github.com/user-attachments/assets/96aa981f-46be-42ad-bef9-b2d7c26a185c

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495808
base-commit: 58bc247f6c1107591687c8b7366433a5e2387e4d
