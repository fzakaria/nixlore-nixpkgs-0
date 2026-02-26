From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vim: 9.1.2109 -> 9.1.2148
Date: Thu, 26 Feb 2026 13:30:17 +0000
Message-ID: <494365.patch.1487739d2bef@nixpkgs.nixlore.dev>
In-Reply-To: <494365@nixpkgs.nixlore.dev>
References: <494365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494365/commits/1487739d2bef229a926798188e008ebab6b3b091
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-25749 and CVE-2026-26269.
https://github.com/vim/vim/security/advisories/GHSA-5w93-4g67-mm43
https://github.com/vim/vim/security/advisories/GHSA-9w5c-hwr9-hc68

https://github.com/vim/vim/compare/v9.1.2109...v9.1.2148
(cherry picked from commit 96e1baee55ad5a2c08fb5dff3a548d57b88787d8)
---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index e335403a14a0..f5f18a30568e 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "9.1.2109";
+  version = "9.1.2148";
 
   outputs = [
     "out"
@@ -11,7 +11,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-Lglu940Uf0ZOaitoI41XK4Xgk7e1UeXsfdIxOMgNQ18=";
+    hash = "sha256-4ZEbfpffPp6kqSQRp7NFioWGRdG+JsVf7unU0Hqn/Xk=";
   };
 
   enableParallelBuilding = true;
