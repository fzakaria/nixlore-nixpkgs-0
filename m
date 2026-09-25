From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] openraPackages_2019.mods.ura: fix homepage
Date: Fri, 25 Sep 2026 22:34:03 +0000
Message-ID: <566990.patch.6d8a78e9ec38@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/6d8a78e9ec3877ea7b850e52c1287bf6719b5382
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra_2019/mods.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra_2019/mods.nix b/pkgs/games/openra_2019/mods.nix
index f26c9c86c289..b2fc7456e69c 100644
--- a/pkgs/games/openra_2019/mods.nix
+++ b/pkgs/games/openra_2019/mods.nix
@@ -315,7 +315,7 @@ in
     version = "431.git.128dc53";
     title = "Red Alert Unplugged";
     meta.description = "Re-imagination of the original Command & Conquer: Red Alert game";
-    meta.homepage = "http://redalertunplugged.com/";
+    meta.homepage = "https://github.com/RAunplugged/uRA";
     src = fetchFromGitHub {
       owner = "RAunplugged";
       repo = "uRA";
