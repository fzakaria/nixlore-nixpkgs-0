From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] scantpaper: take over maintainership
Date: Sun, 15 Nov 2026 04:45:23 +0000
Message-ID: <588469.patch.671b17232302@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/671b1723230224323d98ce68ca8a5543894730ea
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @pacien here:
<https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-7053301488>
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 019b4fba8234..a2f7c1e18708 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -146,7 +146,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "GUI to produce PDFs or DjVus from scanned documents";
     homepage = "https://github.com/carygravel/scantpaper";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = with lib.maintainers; [ jfly ];
     platforms = lib.platforms.linux;
     mainProgram = "scantpaper";
   };
