From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naps2: add maintainer
Date: Fri, 24 Jul 2026 02:18:24 +0000
Message-ID: <545094.patch.7451ea5fc788@nixpkgs.nixlore.dev>
In-Reply-To: <545094@nixpkgs.nixlore.dev>
References: <545094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545094/commits/7451ea5fc78843a600ac84f861d9c9b10c6987af
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naps2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 03a6338a37fd..3e985b972426 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -76,7 +76,10 @@ buildDotnetModule rec {
     homepage = "https://www.naps2.com";
     changelog = "https://github.com/cyanfish/naps2/blob/master/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ eliandoran ];
+    maintainers = with lib.maintainers; [
+      eliandoran
+      magicquark
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "naps2";
   };
