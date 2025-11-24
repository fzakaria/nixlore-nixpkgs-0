From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swh-web-client: 0.9.1 -> 0.9.2
Date: Mon, 24 Nov 2025 19:29:08 +0000
Message-ID: <464664.patch.20cd0aec831d@nixpkgs.nixlore.dev>
In-Reply-To: <464664@nixpkgs.nixlore.dev>
References: <464664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464664/commits/20cd0aec831d49309f2c8c212ef17c6e8baaf2c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-web-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-web-client/default.nix b/pkgs/development/python-modules/swh-web-client/default.nix
index deeba3f3a3b1..7853a89e644b 100644
--- a/pkgs/development/python-modules/swh-web-client/default.nix
+++ b/pkgs/development/python-modules/swh-web-client/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "swh-web-client";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "devel";
     repo = "swh-web-client";
     tag = "v${version}";
-    hash = "sha256-JTVu3fCYEDMWAqGwK+0a2AVyJv5DSGfItEss9CbzsRg=";
+    hash = "sha256-ZZptYLC1os2i0NtBD3mp4QaQQRoKxnr9k8gJuqmpizE=";
   };
 
   build-system = [
