From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-modernclock: 0.2.0-unstable-2024-03-07 -> 0.2.0
Date: Mon, 21 Sep 2026 12:14:05 +0000
Message-ID: <565518.patch.1caf6d8acb41@nixpkgs.nixlore.dev>
In-Reply-To: <565518@nixpkgs.nixlore.dev>
References: <565518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565518/commits/1caf6d8acb411b03c4742e02a9bdd6910ab962f5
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
