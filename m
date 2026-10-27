From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catgirldownloader: 0.5 -> 0.6
Date: Tue, 27 Oct 2026 00:19:02 +0000
Message-ID: <579455.patch.29ee241cfeb2@nixpkgs.nixlore.dev>
In-Reply-To: <579455@nixpkgs.nixlore.dev>
References: <579455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579455/commits/29ee241cfeb2b93f20b8c465746cdec8d65572dc
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirldownloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
index 9c9a542d9c5e..a8fd4828b452 100644
--- a/pkgs/by-name/ca/catgirldownloader/package.nix
+++ b/pkgs/by-name/ca/catgirldownloader/package.nix
@@ -14,7 +14,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "catgirldownloader";
-  version = "0.5";
+  version = "0.6";
 
   __structuredAttrs = true;
   pyproject = false;
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "NyarchLinux";
     repo = "CatgirlDownloader";
     tag = finalAttrs.version;
-    hash = "sha256-+RyQOgqPZN3AnVdd5mtgppQ/z51VIEeEsiW2RFTnVbk=";
+    hash = "sha256-eECkC+yATOuDIixzGTUdvNNhiJNpc6fGf73YtsKrXIU=";
   };
 
   nativeBuildInputs = [
