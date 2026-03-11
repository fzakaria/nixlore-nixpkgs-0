From: "neo" <chojs990222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ec: add neo as maintainer
Date: Wed, 11 Mar 2026 02:22:24 +0000
Message-ID: <498703.patch.0e54761c9274@nixpkgs.nixlore.dev>
In-Reply-To: <498703@nixpkgs.nixlore.dev>
References: <498703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498703/commits/0e54761c927423fbab652eec964eca359f5c1e0b
X-GitHub-Login: chojs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ec/package.nix b/pkgs/by-name/ec/ec/package.nix
index 79cc198e34ef..ce8a38e28556 100644
--- a/pkgs/by-name/ec/ec/package.nix
+++ b/pkgs/by-name/ec/ec/package.nix
@@ -55,7 +55,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/chojs23/ec";
     changelog = "https://github.com/chojs23/ec/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kpbaks ];
+    maintainers = with lib.maintainers; [
+      kpbaks
+      neo
+    ];
     mainProgram = "ec";
   };
 })
