From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: 1.34.6 -> 1.34.7
Date: Tue, 07 Jul 2026 05:02:29 +0000
Message-ID: <539147.patch.ba80d412a1e2@nixpkgs.nixlore.dev>
In-Reply-To: <539147@nixpkgs.nixlore.dev>
References: <539147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539147/commits/ba80d412a1e25a532793e402cf9820578e61f1b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/c-ares/c-ares/releases/tag/v1.34.7

Handles:

 - GHSA-pjmc-gx33-gc76
 - GHSA-jv8r-gqr9-68wj
 - GHSA-6wfj-rwm7-3542 (CVE-2026-33630)

(cherry picked from commit 1eb592928127cabe94171c763f624f3c1443f090)
---
 pkgs/by-name/c-/c-ares/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-ares/package.nix b/pkgs/by-name/c-/c-ares/package.nix
index 4e7a3b2e97ba..96f0afed605f 100644
--- a/pkgs/by-name/c-/c-ares/package.nix
+++ b/pkgs/by-name/c-/c-ares/package.nix
@@ -18,12 +18,12 @@
 
 stdenv.mkDerivation rec {
   pname = "c-ares";
-  version = "1.34.6";
+  version = "1.34.7";
 
   src = fetchurl {
     # Note: tag name varies in some versions, e.g. v1.30.0, c-ares-1_17_0.
     url = "https://github.com/c-ares/c-ares/releases/download/v${version}/c-ares-${version}.tar.gz";
-    hash = "sha256-kS3XzDs+innFL9f7nA9Ozwqqc+Re/aiAJmotbia4TvU=";
+    hash = "sha256-VW94HdGIrZMtyCY/7grTqrpnW0zY5U2GkIaBtDzj4yc=";
   };
 
   outputs = [
