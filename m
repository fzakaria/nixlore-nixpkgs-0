From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pubnub: 10.8.1 -> 10.9.1
Date: Wed, 25 Nov 2026 14:14:37 +0000
Message-ID: <593090.patch.2b1fdd12d34d@nixpkgs.nixlore.dev>
In-Reply-To: <593090@nixpkgs.nixlore.dev>
References: <593090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593090/commits/2b1fdd12d34d61dc0a5034db285ed9af74ce97eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pubnub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
index 3cfdfc321b29..36b869c069bc 100644
--- a/pkgs/development/python-modules/pubnub/default.nix
+++ b/pkgs/development/python-modules/pubnub/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pubnub";
-  version = "10.8.1";
+  version = "10.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pubnub";
     repo = "python";
     tag = finalAttrs.version;
-    hash = "sha256-IFrC7qB1RrVlhYlkLMmONlqlfQMsVAKrO0+JBQnJTu4=";
+    hash = "sha256-aR5hZ/kYom1FH2EAUImlrB27mVotxtdKDYPmLeCqQy8=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
