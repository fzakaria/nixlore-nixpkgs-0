From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [Backport release-26.05] fluxcd-operator: 0.49.0 -> 0.58.1
Date: Thu, 27 Aug 2026 19:20:02 +0000
Message-ID: <557136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557136
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of fluxcd-operator 0.49.0 -> 0.58.1 to `release-26.05`
(no backports were tagged on the original PRs)

Cherry-picked from master:

- 9c9961126829 fluxcd-operator: 0.49.0 -> 0.50.0 (#527273)
- e0d8c9c45e37 fluxcd-operator: 0.50.0 -> 0.52.0 (#530880)
- af24e675e55b treewide: follow some GitHub redirects for `fetchFromGitHub` (#538077)
  — partial pick restricted to `pkgs/by-name/fl/fluxcd-operator` (repo rename `fluxcd-operator` -> `flux-operator`)
- 7c8da776237d fluxcd-operator: 0.52.0 -> 0.54.0 (#539475)
- 3de3f9caeeba fluxcd-operator: 0.54.0 -> 0.55.0 (#542812)
- 8ef669b0c356 fluxcd-operator: 0.55.0 -> 0.56.0 (#545889)
- 7d8b1a135c54 fluxcd-operator: 0.56.0 -> 0.57.0 (#549137)
- 188a6d87daf9 fluxcd-operator: 0.57.0 -> 0.58.1 (#555333)

resulting `pkgs/by-name/fl/fluxcd-operator` is identical to master

- built on aarch64-linux
- tested basic functionality of the binary (`flux-operator --version`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557136
base-commit: ac350bcb9a159e37229535bce88ffc0f5876fd57
