From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: fix build by switching to chardet_5
Date: Sun, 13 Sep 2026 23:58:23 +0000
Message-ID: <563045.patch.cfc6aaf78ed1@nixpkgs.nixlore.dev>
In-Reply-To: <563045@nixpkgs.nixlore.dev>
References: <563045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563045/commits/cfc6aaf78ed1abefde721dc4dbdca62b926d1532
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index 36aab3138bf9..a002b91ed845 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -26,7 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     with python3.pkgs;
     [
       arrow
-      chardet
+      chardet_5
       cryptography
       filelock
       google-api-python-client
