From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] node-glob: add kashw2 maintainer
Date: Tue, 27 Jan 2026 09:42:21 +0000
Message-ID: <484325.patch.0c52b0489321@nixpkgs.nixlore.dev>
In-Reply-To: <484325@nixpkgs.nixlore.dev>
References: <484325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484325/commits/0c52b04893215890d49d4d990ef4e4d10b972e3a
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/node-glob/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/node-glob/package.nix b/pkgs/by-name/no/node-glob/package.nix
index 64cd019cb811..b18227e62f92 100644
--- a/pkgs/by-name/no/node-glob/package.nix
+++ b/pkgs/by-name/no/node-glob/package.nix
@@ -25,6 +25,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/isaacs/node-glob";
     license = lib.licenses.blueOak100;
     mainProgram = "glob-bin";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kashw2 ];
   };
 }
