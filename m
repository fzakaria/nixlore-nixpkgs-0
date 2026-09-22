From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Tue, 22 Sep 2026 17:29:13 +0000
Message-ID: <565941.patch.f0caf0f10eef@nixpkgs.nixlore.dev>
In-Reply-To: <565941@nixpkgs.nixlore.dev>
References: <565941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565941/commits/f0caf0f10eef2a4800bd5349cd2fa0bff275a12e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtforms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms/default.nix b/pkgs/development/python-modules/wtforms/default.nix
index a61ddc582b48..b941d7a70ba5 100644
--- a/pkgs/development/python-modules/wtforms/default.nix
+++ b/pkgs/development/python-modules/wtforms/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "wtforms";
-  version = "3.2.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtforms";
     repo = "wtforms";
     tag = version;
-    hash = "sha256-jwjP/wkk8MdNJbPE8MlkrH4DyR304Ju41nN4lMo3jFs=";
+    hash = "sha256-vV9gWOq2WrJCltcpYvEYZl1vxyK+CyHJEAwiIY+stXk=";
   };
 
   nativeBuildInputs = [
