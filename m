From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2026-01-09 -> 0-unstable-2026-01-22
Date: Fri, 23 Jan 2026 18:02:03 +0000
Message-ID: <483130.patch.e544bee7ab0f@nixpkgs.nixlore.dev>
In-Reply-To: <483130@nixpkgs.nixlore.dev>
References: <483130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483130/commits/e544bee7ab0fa564dba08176223f7bdd5a6a7cf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index bdf1979ea092..04d760855786 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -14,13 +14,13 @@
 
 gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2026-01-09";
+  version = "0-unstable-2026-01-22";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "5cce8434645c249b2a8bfc4bcf10ce8766df9fe6";
-    hash = "sha256-nn6EmsG0RqpljylX4lAXDJC1JTWzzMDVCT+ObhVl5E4=";
+    rev = "be1ae0ea476846bb7e296613f471ba8803b1d7ff";
+    hash = "sha256-9BzzpKun8c9TFzwHHbGxFK6ThfVHRMUUqjwRiS+Lfks=";
   };
 
   nativeBuildInputs = [
