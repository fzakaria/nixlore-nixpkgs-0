From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] degit: add eljamm as maintainer
Date: Tue, 01 Sep 2026 19:20:25 +0000
Message-ID: <558892.patch.1f7b4d82654f@nixpkgs.nixlore.dev>
In-Reply-To: <558892@nixpkgs.nixlore.dev>
References: <558892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558892/commits/1f7b4d82654f9ef583c22fbae925f299efb3e5ce
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/degit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/degit/package.nix b/pkgs/by-name/de/degit/package.nix
index e18a1360d835..7e1cdd060077 100644
--- a/pkgs/by-name/de/degit/package.nix
+++ b/pkgs/by-name/de/degit/package.nix
@@ -129,7 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Make copies of git repositories";
     homepage = "https://github.com/Rich-Harris/degit";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kidonng ];
+    maintainers = with lib.maintainers; [
+      eljamm
+      kidonng
+    ];
     mainProgram = "degit";
   };
 })
