From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vengi-tools: add iedame to maintainers
Date: Sun, 29 Nov 2026 14:46:29 +0000
Message-ID: <595065.patch.a7c36b8a190b@nixpkgs.nixlore.dev>
In-Reply-To: <595065@nixpkgs.nixlore.dev>
References: <595065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595065/commits/a7c36b8a190b85e0ea86da67c0e88943b3186d1b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/vengi-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vengi-tools/package.nix b/pkgs/by-name/ve/vengi-tools/package.nix
index 2e65537b70af..4dd817e66cb9 100644
--- a/pkgs/by-name/ve/vengi-tools/package.nix
+++ b/pkgs/by-name/ve/vengi-tools/package.nix
@@ -138,7 +138,10 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.mit
       lib.licenses.cc-by-sa-30
     ];
-    maintainers = with lib.maintainers; [ fgaz ];
+    maintainers = with lib.maintainers; [
+      fgaz
+      iedame
+    ];
     platforms = lib.platforms.all;
   };
 })
