From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soundcard: 0.4.4 -> 0.4.5
Date: Sat, 20 Sep 2025 23:12:37 +0000
Message-ID: <444797.patch.5c773cec6dfa@nixpkgs.nixlore.dev>
In-Reply-To: <444797@nixpkgs.nixlore.dev>
References: <444797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444797/commits/5c773cec6dfafc0947574733a0d6e4bd36e54f24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soundcard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
index 2648f5f14385..c402616ee1d1 100644
--- a/pkgs/development/python-modules/soundcard/default.nix
+++ b/pkgs/development/python-modules/soundcard/default.nix
@@ -10,7 +10,7 @@
 }:
 let
   pname = "soundcard";
-  version = "0.4.4";
+  version = "0.4.5";
 in
 buildPythonPackage {
   inherit pname version;
@@ -18,7 +18,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-h9+cS47JdYX+RAodnbr6vOzljq5YV+0AXmuzhbIXnP8=";
+    hash = "sha256-BycrqSfjLK/fY05KHKU7mjIYMhpgx9Lgj1S4MqVpRqo=";
   };
 
   patchPhase = ''
