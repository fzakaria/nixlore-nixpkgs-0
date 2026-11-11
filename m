From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livepeer: 0.9.2 -> 0.10.0
Date: Wed, 11 Nov 2026 05:46:40 +0000
Message-ID: <586570.patch.625e2a76a6d0@nixpkgs.nixlore.dev>
In-Reply-To: <586570@nixpkgs.nixlore.dev>
References: <586570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586570/commits/625e2a76a6d0b225c6c285709e3e049a5f1b7173
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index ddf2c6b1fcc7..64245efb87bd 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livepeer";
-  version = "0.9.2";
+  version = "0.10.0";
 
   proxyVendor = true;
-  vendorHash = "sha256-kigeUKkAFmPgh1648Ox4LTUf62Xoa5lYbCmb1Py3OaA=";
+  vendorHash = "sha256-5D7EEXtWORNAmGn5p23n6IZ4uIf84OlOzWUNShHkZxM=";
 
   src = fetchFromGitHub {
     owner = "livepeer";
     repo = "go-livepeer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xLw1xdMoMWViWFBJxjvzirMSRIpWpESRa3dyf80xTps=";
+    hash = "sha256-aGZA7Vf+PgGD+aT34rYZz/HiHDzvBZWMZjG6MZw7T6k=";
   };
 
   nativeBuildInputs = [
