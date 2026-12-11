From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-alertmanager-receiver: 2026.9.23 -> 2026.12.9
Date: Fri, 11 Dec 2026 03:52:49 +0000
Message-ID: <600613.patch.9ddae9dd4507@nixpkgs.nixlore.dev>
In-Reply-To: <600613@nixpkgs.nixlore.dev>
References: <600613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600613/commits/9ddae9dd4507130743f58a9fed7bac9842fcfa25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
index fee7038a29c5..dc5a3f3614d9 100644
--- a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
+++ b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "matrix-alertmanager-receiver";
-  version = "2026.9.23";
+  version = "2026.12.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "metio";
     repo = "matrix-alertmanager-receiver";
     tag = finalAttrs.version;
-    hash = "sha256-uY8Js18w1cgnsm3ZgZQjRp8nQz2NicJLvdloXJx8Hzc=";
+    hash = "sha256-9dvuUiauuAZ9dOHQqSVFGE18kitHv+OMJS9wGyrbfL0=";
   };
 
-  vendorHash = "sha256-hntun3EVFO8lGDumPxW4s3eHPlDEl+9uLly2l0SUBeA=";
+  vendorHash = "sha256-VjY600w9y6aWelbZEOdL2V6LFIyJg5IU8wL0LdP2SkI=";
 
   env.CGO_ENABLED = "0";
 
