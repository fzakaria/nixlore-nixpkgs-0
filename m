From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuls: 0.33.3 -> 0.33.4
Date: Wed, 27 Aug 2025 13:03:54 +0000
Message-ID: <437509.patch.64139fbd4b24@nixpkgs.nixlore.dev>
In-Reply-To: <437509@nixpkgs.nixlore.dev>
References: <437509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437509/commits/64139fbd4b248e5a5c91beac027a5d90c33cd5bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/future-architect/vuls/compare/v0.33.3...v0.33.4

Changelog: https://github.com/future-architect/vuls/blob/refs/tags/v0.33.4/CHANGELOG.md
---
 pkgs/by-name/vu/vuls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
index 1c23853533f7..963b6eb1c17e 100644
--- a/pkgs/by-name/vu/vuls/package.nix
+++ b/pkgs/by-name/vu/vuls/package.nix
@@ -6,13 +6,13 @@
 
 buildGo124Module rec {
   pname = "vuls";
-  version = "0.33.3";
+  version = "0.33.4";
 
   src = fetchFromGitHub {
     owner = "future-architect";
     repo = "vuls";
     tag = "v${version}";
-    hash = "sha256-sIsdXtvMoVi72eHGuJqGQz9dAb9OqAyYvbDT55dnJb8=";
+    hash = "sha256-FPI62wuDcriNMCPkzEZXSlfpCwpQhw0QiZUAJ4OFgic=";
     fetchSubmodules = true;
   };
 
