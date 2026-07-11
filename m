From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.xcode: add 26.6
Date: Sat, 11 Jul 2026 04:25:19 +0000
Message-ID: <540617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540617
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<table role="table">
<thead>
<tr>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_6`</th>
<th>`NIXPKGS_ALLOW_UNFREE=1 nix-build -A darwin.xcode_26_6_Apple_silicon`</th>
</tr>
</thead>
<tbody>
<tr>
<td>
<pre>
`/nix/store/mg9sh5dpxj34ycicrrsvmgj9rcjl79pf-Xcode.app`
</pre>
</td>
<td>
<pre>
`/nix/store/znv0i1v3amg6xcnzikk1vb3nin24gjhk-Xcode.app`
</pre>
</td>
</tr>
<tr>
<td>
https://github.com/user-attachments/assets/872107e4-0c4d-4c52-820a-16179bdd4ce2
</td>
<td>
https://github.com/user-attachments/assets/90478f76-2ac3-4c02-ace6-936fa6267ee4
</td>
</tr>
</tbody>
</table>

https://github.com/user-attachments/assets/2b13dff7-65ba-411c-ac12-d76b19f6aec4

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/540617
base-commit: 4ce4d2c0cf0a955878482bd0895a7be8c39f3d95
