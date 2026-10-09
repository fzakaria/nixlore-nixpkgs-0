From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.silero-vad: 6.2.1 -> 6.3
Date: Fri, 09 Oct 2026 23:04:43 +0000
Message-ID: <572282.patch.0b1ecb3d0dfc@nixpkgs.nixlore.dev>
In-Reply-To: <572282@nixpkgs.nixlore.dev>
References: <572282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572282/commits/0b1ecb3d0dfc6ffaaddae03757924d91efab5b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/silero-vad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/silero-vad/default.nix b/pkgs/development/python-modules/silero-vad/default.nix
index 056c7fc6a656..22c1f39ed949 100644
--- a/pkgs/development/python-modules/silero-vad/default.nix
+++ b/pkgs/development/python-modules/silero-vad/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "silero-vad";
-  version = "6.2.1";
+  version = "6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snakers4";
     repo = "silero-vad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-peGaJkSqjeobgx479OKt8ErorFviTIA7naFPewgab4U=";
+    hash = "sha256-IoGWb40LoEwKRD6Ixcn/ecy/m8+9OsADkqELjP5xTzg=";
   };
 
   build-system = [
