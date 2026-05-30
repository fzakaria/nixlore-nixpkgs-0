From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-call: add bartoostveen as a maintainer
Date: Sat, 30 May 2026 12:31:53 +0000
Message-ID: <525940.patch.708884d57dc7@nixpkgs.nixlore.dev>
In-Reply-To: <525940@nixpkgs.nixlore.dev>
References: <525940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525940/commits/708884d57dc73054cf78aaac8c5251019bf551a6
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
