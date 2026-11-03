From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sslpsk-pmd3: 1.0.3 -> 1.2.2
Date: Tue, 03 Nov 2026 21:59:38 +0000
Message-ID: <582841.patch.d7d47f586c25@nixpkgs.nixlore.dev>
In-Reply-To: <582841@nixpkgs.nixlore.dev>
References: <582841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582841/commits/d7d47f586c25fb7ec3eab4523686b492657a567b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sslpsk-pmd3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sslpsk-pmd3/default.nix b/pkgs/development/python-modules/sslpsk-pmd3/default.nix
index e65aca82a7f9..4409a81859c5 100644
--- a/pkgs/development/python-modules/sslpsk-pmd3/default.nix
+++ b/pkgs/development/python-modules/sslpsk-pmd3/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "sslpsk-pmd3";
-  version = "1.0.3";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "sslpsk-pmd3";
     tag = "v${version}";
-    hash = "sha256-ZOPrMZhtHIpE7QMEYGti+ZjqVv93jzb74rG5Fwhjgyw=";
+    hash = "sha256-+0js1tvV9ulCkGSF1zzjIa+UuJZJTMjPO+jhwRsX3x4=";
   };
 
   build-system = [
