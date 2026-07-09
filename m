From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm-astronaut: 0-unstable-2026-06-17 -> 0-unstable-2026-07-06
Date: Thu, 09 Jul 2026 03:00:10 +0000
Message-ID: <539802.patch.15beeaf6b0f4@nixpkgs.nixlore.dev>
In-Reply-To: <539802@nixpkgs.nixlore.dev>
References: <539802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539802/commits/15beeaf6b0f46caf0b3bae590f133663c6657593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 2edd6e5bb093..1e1083934f43 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "sddm-astronaut";
-  version = "0-unstable-2026-06-17";
+  version = "0-unstable-2026-07-06";
 
   src = fetchFromGitHub {
     owner = "Keyitdev";
     repo = "sddm-astronaut-theme";
-    rev = "cd46736b4135a71700d2225d60eb8e85917585eb";
-    hash = "sha256-5ys3pP5GgkrIua/4II8KiQbWCwK8PZK6Sj3lCMe9q1c=";
+    rev = "292c87b770ff9eab1903dd2c6ddff466faf87fb0";
+    hash = "sha256-O/EMJc1j2TRF3W+vuurzA9j5eG1OXSjGFrYxQbp99KU=";
   };
 
   dontWrapQtApps = true;
