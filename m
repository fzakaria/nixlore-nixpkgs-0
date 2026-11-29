From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-modernclock: 0.2.0-unstable-2024-03-07 -> 0.2.0
Date: Sun, 29 Nov 2026 00:59:30 +0000
Message-ID: <594820.patch.3d6f8430d1d4@nixpkgs.nixlore.dev>
In-Reply-To: <594820@nixpkgs.nixlore.dev>
References: <594820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594820/commits/3d6f8430d1d4021ee1317847cd1a585463b9700a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kde-modernclock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kd/kde-modernclock/package.nix b/pkgs/by-name/kd/kde-modernclock/package.nix
index 6a9578c39711..d57f005b586f 100644
--- a/pkgs/by-name/kd/kde-modernclock/package.nix
+++ b/pkgs/by-name/kd/kde-modernclock/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kde-modernclock";
-  version = "0.2.0-unstable-2024-03-07";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "Prayag2";
