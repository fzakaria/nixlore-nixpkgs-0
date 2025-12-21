From: "Jasi" <jawsi@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmlstarlet: add normalcea to maintainers
Date: Sun, 21 Dec 2025 02:50:59 +0000
Message-ID: <472859.patch.8e3f2b88f1a2@nixpkgs.nixlore.dev>
In-Reply-To: <472859@nixpkgs.nixlore.dev>
References: <472859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472859/commits/8e3f2b88f1a2909fa2336bbc99c0538456909858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlstarlet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
index 4616e388c280..98c36df6b5f3 100644
--- a/pkgs/by-name/xm/xmlstarlet/package.nix
+++ b/pkgs/by-name/xm/xmlstarlet/package.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     mainProgram = "xmlstarlet";
     platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ normalcea ];
   };
 }
