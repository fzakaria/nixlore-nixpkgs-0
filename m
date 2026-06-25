From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] element-call: add bartoostveen as a maintainer
Date: Thu, 25 Jun 2026 23:24:57 +0000
Message-ID: <535424.patch.c05170b77265@nixpkgs.nixlore.dev>
In-Reply-To: <535424@nixpkgs.nixlore.dev>
References: <535424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535424/commits/c05170b772659afed9f539bff38e4539a7ed3d7f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 708884d57dc73054cf78aaac8c5251019bf551a6)
---
 pkgs/by-name/el/element-call/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
index 8b16d255f492..1eb2861f3c5b 100644
--- a/pkgs/by-name/el/element-call/package.nix
+++ b/pkgs/by-name/el/element-call/package.nix
@@ -113,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/element-hq/element-call";
     description = "Group calls powered by Matrix";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ kilimnik ];
+    maintainers = with lib.maintainers; [
+      bartoostveen
+      kilimnik
+    ];
   };
 })
