From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nocasedict: 2.2.0 -> 2.3.0a0
Date: Tue, 07 Jul 2026 18:15:58 +0000
Message-ID: <539344.patch.e98980a2e28a@nixpkgs.nixlore.dev>
In-Reply-To: <539344@nixpkgs.nixlore.dev>
References: <539344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539344/commits/e98980a2e28ae0353fff04ad822a7df1cab9582f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nocasedict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nocasedict/default.nix b/pkgs/development/python-modules/nocasedict/default.nix
index 7dc6d610832a..174a90d8706a 100644
--- a/pkgs/development/python-modules/nocasedict/default.nix
+++ b/pkgs/development/python-modules/nocasedict/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nocasedict";
-  version = "2.2.0";
+  version = "2.3.0a0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pywbem";
     repo = "nocasedict";
     tag = finalAttrs.version;
-    hash = "sha256-e3APYlmeoby0CGoEh4g6ZK27DwWi4EZdpwsRORxly+w=";
+    hash = "sha256-kdgrYm3w0HmSnKkSt/pfvir97phgsTj6AZ6Qaz6EjgE=";
   };
 
   build-system = [
