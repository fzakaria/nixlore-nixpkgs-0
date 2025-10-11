From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "walker: 0.13.26 -> 2.2.0"
Date: Sat, 11 Oct 2025 12:25:10 +0000
Message-ID: <450981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450981
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverts NixOS/nixpkgs#449843

this was a breaking change and renders `walker` unusable - to proceed with this update again requires a number of things, such as:
- a new [elephant](https://github.com/NixOS/nixpkgs/pull/450973) package
- a set of `elephant` data providers, potentially packaged separately?
- a running `elephant` service
- release notes of a breaking change

cc @donovanglover in case they are interested in updating this package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450981
base-commit: fe584505f5ca13f40ff73f6617b3c1349b2d10eb
