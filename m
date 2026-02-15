From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] readpe: adopt
Date: Sun, 15 Feb 2026 18:14:16 +0000
Message-ID: <490775.patch.88ae4141b207@nixpkgs.nixlore.dev>
In-Reply-To: <490775@nixpkgs.nixlore.dev>
References: <490775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490775/commits/88ae4141b207e3601e4689cfab20fa52c80af1a1
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readpe/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
index 57d883aae316..bc1db4f0f4f7 100644
--- a/pkgs/by-name/re/readpe/package.nix
+++ b/pkgs/by-name/re/readpe/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://pev.sourceforge.io/";
     license = lib.licenses.gpl2;
     mainProgram = "readpe";
-    maintainers = with lib.maintainers; [ jeschli ];
+    maintainers = with lib.maintainers; [
+      jeschli
+      mildsunrise
+    ];
     platforms = lib.platforms.linux;
   };
 })
