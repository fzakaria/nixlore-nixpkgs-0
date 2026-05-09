From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion-bootstrapper: 0.0.8-unstable-2024-11-28 -> 0-unstable-2024-11-28
Date: Sat, 09 May 2026 00:04:49 +0000
Message-ID: <518223.patch.866e399f6e5b@nixpkgs.nixlore.dev>
In-Reply-To: <518223@nixpkgs.nixlore.dev>
References: <518223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518223/commits/866e399f6e5b8efe6882fda0582ab0af8c87a40b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion-bootstrapper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scion-bootstrapper/package.nix b/pkgs/by-name/sc/scion-bootstrapper/package.nix
index ab96b3757f3d..bd3a9b4366f6 100644
--- a/pkgs/by-name/sc/scion-bootstrapper/package.nix
+++ b/pkgs/by-name/sc/scion-bootstrapper/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "scion-bootstrapper";
-  version = "0.0.8-unstable-2024-11-28";
+  version = "0-unstable-2024-11-28";
 
   src = fetchFromGitHub {
     owner = "netsec-ethz";
