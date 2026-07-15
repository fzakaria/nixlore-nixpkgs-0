From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cliphist: adopt
Date: Wed, 15 Jul 2026 06:25:59 +0000
Message-ID: <542097.patch.7c3d03bd9885@nixpkgs.nixlore.dev>
In-Reply-To: <542097@nixpkgs.nixlore.dev>
References: <542097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542097/commits/7c3d03bd98850e09a17cc383b1e7efd777c46ff9
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this package in my systems, and since it's maintainer-less I'll adopt it.
---
 pkgs/by-name/cl/cliphist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
index 2928afb2c258..effe6197099b 100644
--- a/pkgs/by-name/cl/cliphist/package.nix
+++ b/pkgs/by-name/cl/cliphist/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/sentriz/cliphist";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ klea ];
     mainProgram = "cliphist";
   };
 })
