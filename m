From: "daroche" <him@daroche.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] klevernotes: fix license
Date: Mon, 03 Aug 2026 16:58:52 +0000
Message-ID: <548876.patch.6c0f6c030e34@nixpkgs.nixlore.dev>
In-Reply-To: <548876@nixpkgs.nixlore.dev>
References: <548876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548876/commits/6c0f6c030e347015e8004f60a36db12b727b844e
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/klevernotes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/misc/klevernotes/default.nix b/pkgs/kde/misc/klevernotes/default.nix
index 51c2718ed61b..178e549fb347 100644
--- a/pkgs/kde/misc/klevernotes/default.nix
+++ b/pkgs/kde/misc/klevernotes/default.nix
@@ -27,7 +27,7 @@ mkKdeDerivation rec {
     bsd3
     cc-by-sa-40
     cc0
-    # TODO: add FSFAP license
+    fsfap
     gpl2Plus
     gpl3Only
     gpl3Plus
