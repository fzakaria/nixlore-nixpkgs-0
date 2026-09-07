From: "Alex Hammi" <45588834+AH-Hammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correct reference to wxwidgets
Date: Mon, 07 Sep 2026 08:28:54 +0000
Message-ID: <560801.patch.4e2e36f3c8d6@nixpkgs.nixlore.dev>
In-Reply-To: <560801@nixpkgs.nixlore.dev>
References: <560801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560801/commits/4e2e36f3c8d6335705fb7911c797d7f5b6570ac5
X-GitHub-Login: AH-Hammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index f7f1a5ee8953..7d0fb203caff 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -134,7 +134,7 @@ let
     else
       versionsImport.${baseName}.libVersion.version;
 
-  wxGTK = wxwidgets_3_2;
+  wxGTK = wxwidgets_3_3;
   python = python3;
   wxPython = python.pkgs.wxpython;
   addonPath = "addon.zip";
