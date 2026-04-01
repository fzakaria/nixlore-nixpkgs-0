From: "Nazar Vinnichuk" <nazar@vinnich.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.synchronicity: 0.11.1 -> 0.12.1
Date: Wed, 01 Apr 2026 19:23:57 +0000
Message-ID: <505776.patch.d6e71728482e@nixpkgs.nixlore.dev>
In-Reply-To: <505776@nixpkgs.nixlore.dev>
References: <505776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505776/commits/d6e71728482efd177a7a31aeb795b4eedb1ab8cc
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/synchronicity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix
index 1509b56d96db..45ff33aad211 100644
--- a/pkgs/development/python-modules/synchronicity/default.nix
+++ b/pkgs/development/python-modules/synchronicity/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "synchronicity";
-  version = "0.11.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modal-labs";
     repo = "synchronicity";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Uyn4apHILBwjHoMkr52IkcFlaX7jx3WzuzZfvdxcDFo=";
+    hash = "sha256-/yN7FrOIVB30MVUZxqy607uG+niF7flxOLh94DvIrhM=";
   };
 
   build-system = [ hatchling ];
