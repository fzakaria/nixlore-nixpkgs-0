From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuls: 0.40.1 -> 0.41.0
Date: Wed, 30 Sep 2026 10:52:47 +0000
Message-ID: <568586.patch.dbe2add365f7@nixpkgs.nixlore.dev>
In-Reply-To: <568586@nixpkgs.nixlore.dev>
References: <568586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568586/commits/dbe2add365f7a1533bf3ac69754460be5c197db7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/future-architect/vuls/compare/v0.40.1...v0.41.0

Changelog: https://github.com/future-architect/vuls/blob/refs/tags/v0.41.0/CHANGELOG.md
---
 pkgs/by-name/vu/vuls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
index b7195510eff9..4d969bfaefe0 100644
--- a/pkgs/by-name/vu/vuls/package.nix
+++ b/pkgs/by-name/vu/vuls/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "vuls";
-  version = "0.40.1";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "future-architect";
     repo = "vuls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IWCdSejQvVu3vkekanuGByKNGmtnhuG8DKBwbGciHi0=";
+    hash = "sha256-GzrB/N0qqZp+JCXI1aw0STKqDYMY4xbBjsMUjJZHR0g=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-Whxh5xtM+WCd/ynqqm3hutx69sLKnZqaTZJwtlFt7Tk=";
+  vendorHash = "sha256-zmThN67hb0//ZWFTaznROaiRrCmNUtDxCul6r+iUbd4=";
 
   ldflags = [
     "-s"
