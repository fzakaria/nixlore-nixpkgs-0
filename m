From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dukpy: 0.5.0 -> 0.5.1
Date: Tue, 10 Feb 2026 16:05:03 +0000
Message-ID: <489131.patch.80e2bdc14259@nixpkgs.nixlore.dev>
In-Reply-To: <489131@nixpkgs.nixlore.dev>
References: <489131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489131/commits/80e2bdc142591e4cc13a3f0b18292a9540d865cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dukpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
index b3be6438855e..5e022acb209a 100644
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "dukpy";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amol-";
     repo = "dukpy";
     tag = version;
-    hash = "sha256-5+SdGHYBron6EwpCf5ByaK8KuqQXhvN73wQUptvgPzc=";
+    hash = "sha256-ZoBkCpilqPwDy0njwXqUIVgKt16jDCdnbDk7EfxzWOM=";
   };
 
   postPatch = ''
