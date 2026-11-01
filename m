From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/PULL_REQUEST_TEMPLATE.md: add location of release notes
Date: Sun, 01 Nov 2026 23:56:59 +0000
Message-ID: <582013.patch.9d6a23c6deca@nixpkgs.nixlore.dev>
In-Reply-To: <582013@nixpkgs.nixlore.dev>
References: <582013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582013/commits/9d6a23c6deca34e149f47a186b2fd70b7d161c04
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index e1bff52adb41..332c7bd00e46 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -25,9 +25,9 @@ However, please do not remove the template, even when nothing is checked!
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
-- Nixpkgs Release Notes
+- [Nixpkgs Release Notes]
   - [ ] Package update: when the change is major or breaking.
-- NixOS Release Notes
+- [NixOS Release Notes]
   - [ ] Module addition: when adding a new NixOS module.
   - [ ] Module update: when the change is significant.
 
@@ -42,3 +42,5 @@ However, please do not remove the template, even when nothing is checked!
 [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
 [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
 [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
+[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
+[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes
