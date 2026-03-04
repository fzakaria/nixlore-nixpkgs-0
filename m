From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dupeguru: update licence from bsd to gplv3
Date: Wed, 04 Mar 2026 03:23:20 +0000
Message-ID: <496465.patch.012ca49b7332@nixpkgs.nixlore.dev>
In-Reply-To: <496465@nixpkgs.nixlore.dev>
References: <496465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496465/commits/012ca49b73329916ea8e5b1dc5b14809c3d090e8
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The licence was changed in 2015.

- See https://github.com/arsenetar/dupeguru/commit/bb9908abb4c25c9cf99bb78414059115475c947a.
---
 pkgs/by-name/du/dupeguru/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dupeguru/package.nix b/pkgs/by-name/du/dupeguru/package.nix
index 201afbaa00a3..6de1948fb9af 100644
--- a/pkgs/by-name/du/dupeguru/package.nix
+++ b/pkgs/by-name/du/dupeguru/package.nix
@@ -76,7 +76,7 @@ python3Packages.buildPythonApplication rec {
     broken = stdenv.hostPlatform.isDarwin;
     description = "GUI tool to find duplicate files in a system";
     homepage = "https://github.com/arsenetar/dupeguru";
-    license = lib.licenses.bsd3;
+    license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ novoxd ];
     mainProgram = "dupeguru";
