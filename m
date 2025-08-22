From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cffconvert: 2.0.0-unstable-2024-02-12 -> 2.0.0
Date: Fri, 22 Aug 2025 17:33:54 +0000
Message-ID: <435940.patch.3ba80bd55515@nixpkgs.nixlore.dev>
In-Reply-To: <435940@nixpkgs.nixlore.dev>
References: <435940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435940/commits/3ba80bd55515ee5dfa657f6150f4e6973851db7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cffconvert/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cffconvert/default.nix b/pkgs/development/python-modules/cffconvert/default.nix
index f7538f6827c4..4c64ac2121da 100644
--- a/pkgs/development/python-modules/cffconvert/default.nix
+++ b/pkgs/development/python-modules/cffconvert/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "cffconvert";
-  version = "2.0.0-unstable-2024-02-12";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
