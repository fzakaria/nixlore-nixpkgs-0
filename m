From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.anonymizeip: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:10 +0000
Message-ID: <586244.patch.f8086e594173@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/f8086e5941735f669a849ac18594cbc9f47d6aa0
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anonymizeip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anonymizeip/default.nix b/pkgs/development/python-modules/anonymizeip/default.nix
index 43c835033341..74ec16f1514a 100644
--- a/pkgs/development/python-modules/anonymizeip/default.nix
+++ b/pkgs/development/python-modules/anonymizeip/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Python library for anonymizing IP addresses";
     homepage = "https://github.com/samuelmeuli/anonymize-ip";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
