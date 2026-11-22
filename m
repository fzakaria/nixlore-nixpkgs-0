From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.24.0 -> 2.24.1
Date: Sun, 22 Nov 2026 19:50:28 +0000
Message-ID: <591824.patch.22675562c128@nixpkgs.nixlore.dev>
In-Reply-To: <591824@nixpkgs.nixlore.dev>
References: <591824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591824/commits/22675562c12820a791edd78c28ae9a796526e155
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index 6e65aef76d70..dbd2974a8c2b 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.24.0";
+  version = "2.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EXnC6btIo4GF+A7/VpHT9qeIlt5YAxfRebfrNN37Dh0=";
+    hash = "sha256-gYoXeQ6oFuZOt6yeHGi/azwjKKAowCmm2GxdA/RXHec=";
   };
 
   __darwinAllowLocalNetworking = true;
