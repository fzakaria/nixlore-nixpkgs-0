From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] python3Packages.meinheld: fix homepage
Date: Fri, 25 Sep 2026 22:02:59 +0000
Message-ID: <566979.patch.f54dfea27ba4@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/f54dfea27ba42409197f1849b432ab384372a5c5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meinheld/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/meinheld/default.nix b/pkgs/development/python-modules/meinheld/default.nix
index fa0b6fccec7b..62781ee9b265 100644
--- a/pkgs/development/python-modules/meinheld/default.nix
+++ b/pkgs/development/python-modules/meinheld/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "High performance asynchronous Python WSGI Web Server";
-    homepage = "https://meinheld.org/";
+    homepage = "https://github.com/mopemope/meinheld";
     license = lib.licenses.bsd3;
   };
 }
