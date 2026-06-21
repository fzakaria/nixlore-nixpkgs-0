From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm-astronaut: 0-unstable-2026-05-12 -> 0-unstable-2026-06-17
Date: Sun, 21 Jun 2026 21:48:56 +0000
Message-ID: <534048.patch.95dea559d420@nixpkgs.nixlore.dev>
In-Reply-To: <534048@nixpkgs.nixlore.dev>
References: <534048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534048/commits/95dea559d42045af7d6c04795a87d048425bbf5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 546d4bace4b1..2edd6e5bb093 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "sddm-astronaut";
-  version = "0-unstable-2026-05-12";
+  version = "0-unstable-2026-06-17";
 
   src = fetchFromGitHub {
     owner = "Keyitdev";
     repo = "sddm-astronaut-theme";
-    rev = "8c85b9c8d00ce70e39320f77071dca2040544f19";
-    hash = "sha256-+Z1igZ4BxRqXr/lxfHEr3I4n/sX8+AIwUr6JFO9yoWs=";
+    rev = "cd46736b4135a71700d2225d60eb8e85917585eb";
+    hash = "sha256-5ys3pP5GgkrIua/4II8KiQbWCwK8PZK6Sj3lCMe9q1c=";
   };
 
   dontWrapQtApps = true;
