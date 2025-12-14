From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-matter-server: 8.1.1 -> 8.1.2b1
Date: Sun, 14 Dec 2025 12:27:26 +0000
Message-ID: <470718.patch.d12d8ec1f6c4@nixpkgs.nixlore.dev>
In-Reply-To: <470718@nixpkgs.nixlore.dev>
References: <470718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470718/commits/d12d8ec1f6c4374184486e0fe4a66462c5c1e914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-matter-server/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index 811cebe76442..e2a05be15fbb 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -36,13 +36,13 @@
 }:
 
 let
-  version = "8.1.1";
+  version = "8.1.2b1";
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-matter-server";
     tag = version;
-    hash = "sha256-vTJGe6OGFM+q9+iovsQMPwkrHNg2l4pw9BFEtSA/vmA=";
+    hash = "sha256-BVc8QdNUJMFaniSp1V+DQZXjksbAUuPbAi8E8m1jKEE=";
   };
 
   paaCerts = stdenvNoCC.mkDerivation rec {
