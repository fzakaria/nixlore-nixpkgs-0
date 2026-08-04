From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cel-python: 0.5.0 -> 0.5
Date: Tue, 04 Aug 2026 12:52:38 +0000
Message-ID: <549131.patch.12b852bf9738@nixpkgs.nixlore.dev>
In-Reply-To: <549131@nixpkgs.nixlore.dev>
References: <549131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549131/commits/12b852bf97389a2598deb63a5df27384cf310f38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cel-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cel-python/default.nix b/pkgs/development/python-modules/cel-python/default.nix
index 46ce25d69767..fdeeeccdd371 100644
--- a/pkgs/development/python-modules/cel-python/default.nix
+++ b/pkgs/development/python-modules/cel-python/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cel-python";
-  version = "0.5.0";
+  version = "0.5";
   pyproject = true;
   __structuredAttrs = true;
 
