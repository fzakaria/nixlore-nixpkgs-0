From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadow: use python packages from nixpkgs in system tests
Date: Thu, 09 Jul 2026 15:27:12 +0000
Message-ID: <540030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540030
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/519044 introduced a NixOS test using the `shadow` package upstream test framework. This framework depends on python packages that are not yet part of nixpkgs. These packages are being added in these PRs:

- https://github.com/NixOS/nixpkgs/pull/539953
- https://github.com/NixOS/nixpkgs/pull/539958

Once these PRs are merged, the test definition should be updated to use these packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540030
