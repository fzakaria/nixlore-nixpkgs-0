From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] goshs: 2.1.1 -> 2.1.2
Date: Fri, 31 Jul 2026 18:22:43 +0000
Message-ID: <547861.patch.7459911ed512@nixpkgs.nixlore.dev>
In-Reply-To: <547861@nixpkgs.nixlore.dev>
References: <547861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547861/commits/7459911ed512a72dbb2547f63a7c1319f85c4464
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://redirect.github.com/patrickhener/goshs/compare/v2.1.1...v2.1.2

Changelog: https://redirect.github.com/patrickhener/goshs/releases/tag/refs/tags/v2.1.2
(cherry picked from commit 7ce36dfd7f7a3ae674625950e1a9ee8ea01b4954)
---
 pkgs/by-name/go/goshs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index c7c3a79c9e48..59073c6866b1 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "goshs";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "patrickhener";
     repo = "goshs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BbkAt+pL3M/LBugaUgIV26ziUsMnWe+fOHKpmddE2Ng=";
+    hash = "sha256-/9z5WjJN6JTVZO0b0ScPmxegZVb2PhjvDl5BbPwDxSw=";
   };
 
   vendorHash = "sha256-CAl4yYAM/GQaLbUUNjgMN6A3Vqw4D+kpG9G2WXw6mRU=";
