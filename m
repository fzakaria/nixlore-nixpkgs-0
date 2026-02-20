From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balanceofsatoshis: add maintainer starius
Date: Fri, 20 Feb 2026 18:58:54 +0000
Message-ID: <492554.patch.1fb61e7d3445@nixpkgs.nixlore.dev>
In-Reply-To: <492554@nixpkgs.nixlore.dev>
References: <492554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492554/commits/1fb61e7d3445607a3ee1b02948315a2b7a1f5a50
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balanceofsatoshis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balanceofsatoshis/package.nix b/pkgs/by-name/ba/balanceofsatoshis/package.nix
index c98bfb89d12f..aed2317fb47b 100644
--- a/pkgs/by-name/ba/balanceofsatoshis/package.nix
+++ b/pkgs/by-name/ba/balanceofsatoshis/package.nix
@@ -30,6 +30,9 @@ buildNpmPackage rec {
     homepage = "https://github.com/alexbosworth/balanceofsatoshis";
     license = lib.licenses.mit;
     mainProgram = "bos";
-    maintainers = with lib.maintainers; [ mariaa144 ];
+    maintainers = with lib.maintainers; [
+      mariaa144
+      starius
+    ];
   };
 }
