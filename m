From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-orjson-renderer: 1.7.3 -> 1.8.0
Date: Sun, 21 Dec 2025 05:23:54 +0000
Message-ID: <472887.patch.4f5b11a70037@nixpkgs.nixlore.dev>
In-Reply-To: <472887@nixpkgs.nixlore.dev>
References: <472887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472887/commits/4f5b11a70037294857a21446e9d976ab77bccdd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-orjson-renderer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
index a234c66c9929..1a2491e4a3c7 100644
--- a/pkgs/development/python-modules/drf-orjson-renderer/default.nix
+++ b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "drf-orjson-renderer";
-  version = "1.7.3";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
