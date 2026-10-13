From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] censor: 0.10.1 -> 0.10.2
Date: Tue, 13 Oct 2026 21:22:52 +0000
Message-ID: <573777.patch.1f65067a81f7@nixpkgs.nixlore.dev>
In-Reply-To: <573777@nixpkgs.nixlore.dev>
References: <573777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573777/commits/1f65067a81f7373b9df353b7351b87e768385836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/censor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/censor/package.nix b/pkgs/by-name/ce/censor/package.nix
index b4f3b1474b14..44b5afc375ee 100644
--- a/pkgs/by-name/ce/censor/package.nix
+++ b/pkgs/by-name/ce/censor/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "censor";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "censor";
     repo = "Censor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cNUokMWbvwPIq6gdnwkPwMWBlqo3HjqLeSyPyEDYrts=";
+    hash = "sha256-52J/7Bpl7jY/Cq7LTKoFm1lZL+hiSMU5kArejLxehQs=";
   };
 
   postPatch = ''
