From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-kadmin-rs: 0.7.4 -> 0.7.5
Date: Wed, 28 Oct 2026 20:47:55 +0000
Message-ID: <580228.patch.032eb7bfce56@nixpkgs.nixlore.dev>
In-Reply-To: <580228@nixpkgs.nixlore.dev>
References: <580228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580228/commits/032eb7bfce56fa84d5a3c3926ac475f2b8b399ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-kadmin-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-kadmin-rs/default.nix b/pkgs/development/python-modules/python-kadmin-rs/default.nix
index ea518e4be8bc..06231ff2af78 100644
--- a/pkgs/development/python-modules/python-kadmin-rs/default.nix
+++ b/pkgs/development/python-modules/python-kadmin-rs/default.nix
@@ -9,19 +9,19 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "python-kadmin-rs";
-  version = "0.7.4";
+  version = "0.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authentik-community";
     repo = "kadmin-rs";
     tag = "kadmin/version/${finalAttrs.version}";
-    hash = "sha256-IEQ7j3GoSMUD1ySaGTLmznN+5BttOzm0+VwYHuwdayQ=";
+    hash = "sha256-+PHTtVWN7tU1VnInXl7sMEy/Bpd+pTZU+rIKZssxiPk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ZVJrPb6iH5KhS7jD8QLSD4iibUKjyhc8oD6ogi3F+rk=";
+    hash = "sha256-EkzG7Y+BZUjil/kMTGnCtCesySxGtCfRjLLuGUqEN8s=";
   };
 
   # The include directories of krb5 and heimdal contain overlapping paths.
