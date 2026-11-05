From: "ByteZ1337" <42820438+ByteZ1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] chatterino7: ignore old v7.x.x versions in updateScript
Date: Thu, 05 Nov 2026 08:12:48 +0000
Message-ID: <583510.patch.0a828f24a1c5@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/0a828f24a1c503369ac922e2ae8cc44941cb582d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino7/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index 111cb1760692..c92068152be9 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -28,7 +28,7 @@
 
       passthru.updateScript = gitUpdater {
         rev-prefix = "v";
-        ignoredVersions = "beta";
+        ignoredVersions = "beta|^7\\.";
       };
 
       meta = {
