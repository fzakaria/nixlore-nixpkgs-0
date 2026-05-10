From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] drawy: correct licenses
Date: Sun, 10 May 2026 09:35:29 +0000
Message-ID: <518629.patch.bb28ced1c909@nixpkgs.nixlore.dev>
In-Reply-To: <518629@nixpkgs.nixlore.dev>
References: <518629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518629/commits/bb28ced1c909b90490248ce6e442c47123f47dc6
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, drawy was GPL-3-Only. After being transferred to
the KDE GitLab, it was re-licensed based on the KDE reuse
system. See https://invent.kde.org/graphics/drawy/-/tree/master/LICENSES.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/dr/drawy/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
index db2c2d64113e..c44ef3ca7ba6 100644
--- a/pkgs/by-name/dr/drawy/package.nix
+++ b/pkgs/by-name/dr/drawy/package.nix
@@ -56,7 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Handy and infinite brainstorming tool";
     homepage = "https://apps.kde.org/drawy/";
-    license = lib.licenses.gpl3Only;
+    changelog = "https://invent.kde.org/graphics/drawy/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+      cc-by-sa-40
+      cc0
+      gpl2Plus
+      gpl3Plus
+      lgpl2Plus
+      mit
+      ofl
+    ];
     maintainers = with lib.maintainers; [
       quarterstar
       sigmasquadron
