From: "breezeight" <breezeight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openproject-cli: init at 0.5.3
Date: Sun, 21 Sep 2025 17:10:03 +0000
Message-ID: <445012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445012
X-GitHub-Login: breezeight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [OpenProject CLI](https://github.com/opf/openproject-cli),  
a command-line tool for interacting with the OpenProject API v3.  
Provides commands for managing projects, work packages, and notifications.

###### Things done

- [x] Tested using sandboxing (`nix build --option sandbox true`)
- Built on platform(s)
  - [x] macOS aarch64-darwin
  - [x] Linux x86_64
- [x] Tested basic functionality (`op --version`, `openproject-cli --help`)
- [x] Verified shell completions for bash, zsh, and fish
- [x] Ensured proper meta attributes (`mainProgram`, `license`, etc.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Notes

- Provides both `openproject-cli` and `op` binary aliases.
- No extra dependencies beyond Go standard library.
- Tested with OpenProject 13.x and 14.x instances.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445012
base-commit: 51c8f9cfaae8306d135095bcdb3df9027f95542d
