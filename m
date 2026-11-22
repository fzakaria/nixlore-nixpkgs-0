From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [Backport release-26.05] linuxPackages.nvidiaPackages.production: 595.71.05 -> 595.112.07
Date: Sun, 22 Nov 2026 12:44:35 +0000
Message-ID: <591719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591719
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvidia.custhelp.com/app/answers/detail/a_id/5861/~/security-bulletin%3A-nvidia-gpu-display-driver---september-2026

Addresses way too many CVEs:

CVE-2026-47587, CVE-2026-47567, CVE-2026-47549, CVE-2026-47566, CVE-2026-47596, CVE-2026-47601, CVE-2026-47595, CVE-2026-47491, CVE-2026-47489, CVE-2026-47516, CVE-2026-47572, CVE-2026-47569, CVE-2026-47560, CVE-2026-47563, CVE-2026-47561, CVE-2026-47559, CVE-2026-47558, CVE-2026-47556, CVE-2026-47553, CVE-2026-47552, CVE-2026-47551, CVE-2026-47548, CVE-2026-47545, CVE-2026-47540, CVE-2026-47530, CVE-2026-47528, CVE-2026-47523, CVE-2026-47514, CVE-2026-47513, CVE-2026-47512, CVE-2026-47511, CVE-2026-47510, CVE-2026-47508, CVE-2026-47507, CVE-2026-47501, CVE-2026-47500, CVE-2026-47494, CVE-2026-47600, CVE-2026-47599, CVE-2026-47597, CVE-2026-47588, CVE-2026-47594, CVE-2026-47592, CVE-2026-47591, CVE-2026-47590, CVE-2026-47589, CVE-2026-47554, CVE-2026-47602, CVE-2026-47598, CVE-2026-47533, CVE-2026-47538, CVE-2026-47547, CVE-2026-47546, CVE-2026-47543, CVE-2026-47542, CVE-2026-47537, CVE-2026-47529, CVE-2026-47527, CVE-2026-47525, CVE-2026-47524, CVE-2026-47515, CVE-2026-47509, CVE-2026-47532, CVE-2026-47522, CVE-2026-47586, CVE-2026-47565, CVE-2026-47518, CVE-2026-47534, CVE-2026-47557, CVE-2026-47555, CVE-2026-47517, CVE-2026-47492, CVE-2026-47603, CVE-2026-47604, CVE-2026-47568, CVE-2026-47526, CVE-2026-47531, CVE-2026-47562, CVE-2026-47502, CVE-2026-47504

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/591719
base-commit: 1af74e9e16942f93950b35ff953af23d4f7491b9
