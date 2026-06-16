From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usque: 3.0.0 -> 3.0.1
Date: Tue, 16 Jun 2026 20:08:42 +0000
Message-ID: <532444.patch.1b61eaef3d76@nixpkgs.nixlore.dev>
In-Reply-To: <532444@nixpkgs.nixlore.dev>
References: <532444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532444/commits/1b61eaef3d76153aa707c8017b253305132f658e
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usque/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
index ec628309ca99..f0b40e16108a 100644
--- a/pkgs/by-name/us/usque/package.nix
+++ b/pkgs/by-name/us/usque/package.nix
@@ -10,15 +10,15 @@
 }:
 buildGo125Module (finalAttrs: {
   pname = "usque";
-  version = "3.0.0";
+  version = "3.0.1";
   src = fetchFromGitHub {
     owner = "Diniboy1123";
     repo = "usque";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xgndE4kfR7LVLBvcxJ68Yq0NLN+8zyciMYaP9K+qS9M=";
+    hash = "sha256-4vFlHJINMDlaOC+R5Q+vUhmyrXlv1r8UiNVRx8juxZ4=";
   };
 
-  vendorHash = "sha256-29f/5PnmqaVS8PP1xVksgszFk3GyYZXXGDD1hjE/iSA=";
+  vendorHash = "sha256-/SYyIWRr+uwF5Jr5Ql08a+WwrZMXmKEa+Q7Nxzt2wKw=";
 
   ldflags = [
     "-s"
