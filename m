From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.attrsets: remove deprecated names
Date: Thu, 09 Oct 2025 19:20:01 +0000
Message-ID: <450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450404
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These have been deprecated for long enough.

- `lib.attrsets.cartesianProductOfSets` was deprecated in 228621e42dc43 (Apr 15, 2024)
- `lib.attrsets.zip` was deprecated in fcbc4fe9ffe55 (2013!)
- `lib.attrsets.zipWithNames` was deprecated in 00127bef3f2d7 (2009!)

The time has come.

I didn't add a release note, but can if needed.

## Things done

- [x] Ran `nix-build lib/tests/release.nix`
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450404
base-commit: 3050865cc3fafc37183e800eb31f9063b74ccbe5
