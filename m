From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.vscode-remote-ssh: drop
Date: Fri, 12 Sep 2025 17:53:54 +0000
Message-ID: <442430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442430
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't pass and hasn't done so since [its introduction](https://github.com/NixOS/nixpkgs/pull/243500#issuecomment-1636642197). Better no test than one which doesn't do what it says on the tin. There are existing and passing vscodium tests.

Pointed out by @bobby285271 [here](https://github.com/NixOS/nixpkgs/pull/442201#issuecomment-3284597302).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442430
base-commit: d88a0a659a8415d2e427a27b540a67b9ae6ade01
