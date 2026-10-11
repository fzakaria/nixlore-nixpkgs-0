From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digital: fix update check
Date: Sun, 11 Oct 2026 12:17:25 +0000
Message-ID: <572788.patch.2628ab642fb2@nixpkgs.nixlore.dev>
In-Reply-To: <572788@nixpkgs.nixlore.dev>
References: <572788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572788/commits/2628ab642fb29e98a8ecf224cf64983258aab8a9
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digital/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index a2f8a70d0d98..6a6c1a778792 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -26,7 +26,7 @@ maven.buildMavenPackage (finalAttrs: {
   # provide that version number manually as a property.
   # (see https://github.com/hneemann/Digital/issues/289#issuecomment-513721481)
   # Also use the v0.31 commit date as a build and output timestamp.
-  mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=${finalAttrs.version} -Dproject.build.outputTimestamp=2024-09-03T14:02:31+02:00 -DbuildTimestamp=2024-09-03T14:02:31+02:00";
+  mvnParameters = "-Pno-git-rev -Dgit.commit.id.describe=v${finalAttrs.version} -Dproject.build.outputTimestamp=2024-09-03T14:02:31+02:00 -DbuildTimestamp=2024-09-03T14:02:31+02:00";
   mvnHash = "sha256-qFJvpxK6PDmMfeL5fKVHUzK2NRLcQhQ3PJbwv2hYZqY=";
 
   nativeBuildInputs = [
