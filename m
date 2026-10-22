From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.serializable: 1.1.0 -> 1.3.2
Date: Thu, 22 Oct 2026 11:20:57 +0000
Message-ID: <577289.patch.d3c179cc2d2c@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/d3c179cc2d2c0bda7ab039b0f81c7b5c09e5622d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 4bd419a46dbc..723a6de8628b 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "serializable";
-  version = "1.1.0";
+  version = "1.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
