From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xournalpp: add iedame as maintainer
Date: Fri, 06 Feb 2026 21:39:26 +0000
Message-ID: <487763.patch.51dd40c285ba@nixpkgs.nixlore.dev>
In-Reply-To: <487763@nixpkgs.nixlore.dev>
References: <487763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487763/commits/51dd40c285baa74407de7dc94ee0ad04dfd89f59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31a2e0f42d1fbd1ecfe1a9809924238fda55ce1f)
---
 pkgs/by-name/xo/xournalpp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 141c43ee999a..0440748876fe 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -86,7 +86,10 @@ stdenv.mkDerivation rec {
     homepage = "https://xournalpp.github.io/";
     changelog = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ sikmir ];
+    maintainers = with lib.maintainers; [
+      iedame
+      sikmir
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "xournalpp";
   };
