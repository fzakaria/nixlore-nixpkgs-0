From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: 15.0.4 -> 15.0.5
Date: Wed, 15 Jul 2026 15:08:06 +0000
Message-ID: <542266.patch.f1ba17f34db3@nixpkgs.nixlore.dev>
In-Reply-To: <542266@nixpkgs.nixlore.dev>
References: <542266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542266/commits/f1ba17f34db384f000d8f21ecf013748f246b184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/15.0.5.md
Security announcement: https://codeberg.org/forgejo/security-announcements/issues/56
Diff: https://codeberg.org/forgejo/forgejo/compare/v15.0.4...v15.0.5
See also: https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.5

(cherry picked from commit 31833bb654f2778f8de6b78ebce5c25aed5e4c63)
---
 pkgs/by-name/fo/forgejo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 29c9b2a22a96..474e72baff85 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "15.0.4";
-  hash = "sha256-8AMq5CT4q7aaF5gj9d5+JINp5rrI5U98juI9BA0wVVo=";
+  version = "15.0.5";
+  hash = "sha256-S+x/YEfQrYIzHLnZ7LDLnkMYVN3TajwS7SHydM8uMPQ=";
   npmDepsHash = "sha256-BZSYjEsjUqMYWu3EUP+K35hqSOniv8Y6ek5bEC2vTPg=";
   vendorHash = "sha256-00QiJ8W76FdG96fmsIRLkaYlMQTZoIRmRd/qYGyPuig=";
   lts = true;
