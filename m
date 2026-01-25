From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stress-ng: add dbeley as maintainer
Date: Sun, 25 Jan 2026 22:41:01 +0000
Message-ID: <483792.patch.2799ed00ee84@nixpkgs.nixlore.dev>
In-Reply-To: <483792@nixpkgs.nixlore.dev>
References: <483792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483792/commits/2799ed00ee848be586e91b43a4c2f201497893d1
X-GitHub-Login: dbeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stress-ng/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stress-ng/package.nix b/pkgs/by-name/st/stress-ng/package.nix
index 7a4b95f0fc1a..3bc0b59725da 100644
--- a/pkgs/by-name/st/stress-ng/package.nix
+++ b/pkgs/by-name/st/stress-ng/package.nix
@@ -94,7 +94,10 @@ stdenv.mkDerivation rec {
     downloadPage = "https://github.com/ColinIanKing/stress-ng/tags";
     changelog = "https://github.com/ColinIanKing/stress-ng/raw/V${version}/debian/changelog";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = with lib.maintainers; [
+      c0bw3b
+      dbeley
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "stress-ng";
   };
