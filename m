From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hue-plus: 1.4.5 -> .1.4.5
Date: Thu, 28 Aug 2025 22:01:37 +0000
Message-ID: <438051.patch.181e787d8799@nixpkgs.nixlore.dev>
In-Reply-To: <438051@nixpkgs.nixlore.dev>
References: <438051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438051/commits/181e787d879904a78917667c40eb2979ef2bbfe4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hue-plus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/hue-plus/default.nix b/pkgs/applications/misc/hue-plus/default.nix
index c7703c6931bb..d5af8dca5ab9 100644
--- a/pkgs/applications/misc/hue-plus/default.nix
+++ b/pkgs/applications/misc/hue-plus/default.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "hue-plus";
-  version = "1.4.5";
+  version = ".1.4.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
