From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livepeer: 0.8.10 -> 0.9.2
Date: Wed, 24 Jun 2026 10:30:15 +0000
Message-ID: <534890.patch.6109ad197a14@nixpkgs.nixlore.dev>
In-Reply-To: <534890@nixpkgs.nixlore.dev>
References: <534890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534890/commits/6109ad197a1475c39547030d9eb1aa6a3a36bb96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index 4f6bce500ea0..ddf2c6b1fcc7 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livepeer";
-  version = "0.8.10";
+  version = "0.9.2";
 
   proxyVendor = true;
-  vendorHash = "sha256-Cn7GHNrFjGgzKPjSVGnoRE9Q2gd3Ji/ZrdVGB9v+0A8=";
+  vendorHash = "sha256-kigeUKkAFmPgh1648Ox4LTUf62Xoa5lYbCmb1Py3OaA=";
 
   src = fetchFromGitHub {
     owner = "livepeer";
     repo = "go-livepeer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jz8lgZItPDzAGKJrAFLiEUJ5nyTdw6kGneP6LtmWDYw=";
+    hash = "sha256-xLw1xdMoMWViWFBJxjvzirMSRIpWpESRa3dyf80xTps=";
   };
 
   nativeBuildInputs = [
