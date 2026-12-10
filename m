From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okms-cli: 0.6.0 -> 0.7.0
Date: Thu, 10 Dec 2026 23:06:31 +0000
Message-ID: <600545.patch.4b21bc7c7c46@nixpkgs.nixlore.dev>
In-Reply-To: <600545@nixpkgs.nixlore.dev>
References: <600545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600545/commits/4b21bc7c7c4633dee9738c8106b621966a99fa69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okms-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okms-cli/package.nix b/pkgs/by-name/ok/okms-cli/package.nix
index aa0ec6fb6749..4163042737cf 100644
--- a/pkgs/by-name/ok/okms-cli/package.nix
+++ b/pkgs/by-name/ok/okms-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "okms-cli";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "ovh";
     repo = "okms-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y07W8XuPrQ+47PdKddUhuk9S1bsAfxAfPXQCAl8mXak=";
+    hash = "sha256-jWINvzSmyiJgMzTSKgDkN3dyfS810TuQBykd1iqLaa0=";
   };
 
-  vendorHash = "sha256-TjFmFdDAZ5TfIcPyCnMMJNwlStSrOfBMUPAbuorE08Q=";
+  vendorHash = "sha256-bUsnsUq8sW2MurcMmTX7wz+hBPpe5XQDOCRmJ+SZmjE=";
 
   ldflags = [
     "-s"
