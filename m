From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obscura: 0.2.2 -> 0.2.5
Date: Thu, 22 Oct 2026 00:58:29 +0000
Message-ID: <577144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577144
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use simdutf-enabled rusty_v8 archives to match the feature enabled by deno_core and avoid undefined simdutf symbols at link time. Update the updater to preserve this archive selection.

Also just updated the package in general

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577144
base-commit: f52dc5467ee0c442f2d21ebb6b9beaee880668a9
