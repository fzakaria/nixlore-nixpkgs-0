From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-menu: 0.4.5 -> 0.5.3
Date: Wed, 11 Feb 2026 21:57:40 +0000
Message-ID: <489555.patch.f48f9f1419ec@nixpkgs.nixlore.dev>
In-Reply-To: <489555@nixpkgs.nixlore.dev>
References: <489555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489555/commits/f48f9f1419ecfec37dda7f2a03279a9e583c97ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitwarden-menu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
index ed5ef5cb7112..d08d61551c61 100644
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ b/pkgs/applications/misc/bitwarden-menu/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonApplication (finalAttrs: {
   pname = "bitwarden-menu";
-  version = "0.4.5";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bitwarden_menu";
     inherit (finalAttrs) version;
-    hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
+    hash = "sha256-kLGo+Wg+M2hh1IASKO6WfRmm7p08E6o+1h27ZWxachE=";
   };
 
   nativeBuildInputs = [
