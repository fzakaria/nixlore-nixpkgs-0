From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-tools: fix changelog URL
Date: Mon, 27 Apr 2026 21:35:19 +0000
Message-ID: <514210.patch.eef38a96c60a@nixpkgs.nixlore.dev>
In-Reply-To: <514210@nixpkgs.nixlore.dev>
References: <514210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514210/commits/eef38a96c60a31dc5b3396a25784ddf5fd58d46d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-tools/package.nix b/pkgs/by-name/gi/git-tools/package.nix
index ca96ce256e8a..9d2d4a82923d 100644
--- a/pkgs/by-name/gi/git-tools/package.nix
+++ b/pkgs/by-name/gi/git-tools/package.nix
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/MestreLion/git-tools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/MestreLion/git-tools/releases/tag/${finalAttrs.src.tag}";
     description = "Assorted git tools, including git-restore-mtime";
     homepage = "https://github.com/MestreLion/git-tools";
     license = lib.licenses.gpl3Only;
