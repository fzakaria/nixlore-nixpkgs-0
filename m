From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kestra: 2.0.0 -> 1.3.0
Date: Tue, 20 Oct 2026 15:52:37 +0000
Message-ID: <576459.patch.761c546d6145@nixpkgs.nixlore.dev>
In-Reply-To: <576459@nixpkgs.nixlore.dev>
References: <576459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576459/commits/761c546d6145d37c6ebab06966ac45f0e8427f8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kestra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index eca72800cac0..1b1d3e3ed871 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kestra";
-  version = "2.0.0";
+  version = "1.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
