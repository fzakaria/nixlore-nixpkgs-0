From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-mqtt: 2026.11.5 -> 2026.12.0
Date: Wed, 02 Dec 2026 06:04:28 +0000
Message-ID: <596442.patch.d5a76c7218c5@nixpkgs.nixlore.dev>
In-Reply-To: <596442@nixpkgs.nixlore.dev>
References: <596442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596442/commits/d5a76c7218c5e14d92ddae27387ff89b3e162e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-mqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
index 32b77797e0a5..6704a0a9dd6f 100644
--- a/pkgs/development/python-modules/victron-mqtt/default.nix
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "victron-mqtt";
-  version = "2026.11.5";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomer-w";
     repo = "victron_mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mi+f+nlD7VwGfcri8Qwg6WG6dn9Axq0QJUk4g3v22+o=";
+    hash = "sha256-cG/aYbnMPC9+m9aptwdapzoiP9Hnry4k8KcWa2G7Wec=";
   };
 
   build-system = [
