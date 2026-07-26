From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.igloohome-api: 0.1.1 -> 0.1.2
Date: Sun, 26 Jul 2026 22:33:45 +0000
Message-ID: <546103.patch.5ebda103dc3e@nixpkgs.nixlore.dev>
In-Reply-To: <546103@nixpkgs.nixlore.dev>
References: <546103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546103/commits/5ebda103dc3e224c39d6f5ea93bd4ab50924d17e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/igloohome-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/igloohome-api/default.nix b/pkgs/development/python-modules/igloohome-api/default.nix
index 4e6b5a2c9b32..521a4a9b67eb 100644
--- a/pkgs/development/python-modules/igloohome-api/default.nix
+++ b/pkgs/development/python-modules/igloohome-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "igloohome-api";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keithle888";
     repo = "igloohome-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BLmmypbvYTgQisT0+9Ym1ZTK6asAP2tWXP2DWhKYM7U=";
+    hash = "sha256-/gPMAqt1Qdsydp1Mv4P4vXFpS8FsZHMYv47Da8QKw8o=";
   };
 
   build-system = [ hatchling ];
