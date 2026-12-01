From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-docs: 1.14.2 -> 1.15.0
Date: Tue, 01 Dec 2026 07:44:36 +0000
Message-ID: <595989.patch.1e1f05efea9f@nixpkgs.nixlore.dev>
In-Reply-To: <595989@nixpkgs.nixlore.dev>
References: <595989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595989/commits/1e1f05efea9f780a1527f2adf41ded81db115c36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helm-docs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helm-docs/package.nix b/pkgs/by-name/he/helm-docs/package.nix
index 91193a4fafb2..03cbbf86dc71 100644
--- a/pkgs/by-name/he/helm-docs/package.nix
+++ b/pkgs/by-name/he/helm-docs/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helm-docs";
-  version = "1.14.2";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "norwoodj";
     repo = "helm-docs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-a7alzjh+vjJPw/g9yaYkOUvwpgiqCrtKTBkV1EuGYtk=";
+    hash = "sha256-9xxUAkyY08WbeB6rzElpxlOOZayFwQzgr+ePs0YW80A=";
   };
 
-  vendorHash = "sha256-9VSjxnc804A+PTMy0ZoNWNkHAjh3/kMK0XoEfI/LgEY=";
+  vendorHash = "sha256-jXRTovu2abQ/XLWVvdPWBhpyg1ipMNivM4THZEDGNhY=";
 
   subPackages = [ "cmd/helm-docs" ];
   ldflags = [
