From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: enable structuredAttrs
Date: Fri, 14 Aug 2026 15:47:14 +0000
Message-ID: <552697.patch.beee139e397f@nixpkgs.nixlore.dev>
In-Reply-To: <552697@nixpkgs.nixlore.dev>
References: <552697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552697/commits/beee139e397fe1df7d8362bb85a2b7219b7e31b0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-prefetch-scripts/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 75b8f76e956f..2c5e13b0bb1c 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -44,6 +44,8 @@ let
 
       preferLocalBuild = true;
 
+      __structuredAttrs = true;
+
       meta = {
         description = "Script used to obtain source hashes for fetch${tool}";
         maintainers = with lib.maintainers; [ bennofs ];
