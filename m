From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] packwiz: add bddvlpr to maintainers
Date: Wed, 08 Apr 2026 08:54:35 +0000
Message-ID: <507828.patch.a2f7282554fc@nixpkgs.nixlore.dev>
In-Reply-To: <507828@nixpkgs.nixlore.dev>
References: <507828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507828/commits/a2f7282554fc73d8674d7599b486c80107c19db6
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packwiz/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/packwiz/package.nix b/pkgs/by-name/pa/packwiz/package.nix
index d67bf7e3dccf..70f2444ee8c2 100644
--- a/pkgs/by-name/pa/packwiz/package.nix
+++ b/pkgs/by-name/pa/packwiz/package.nix
@@ -36,7 +36,10 @@ buildGoModule {
     description = "Command line tool for editing and distributing Minecraft modpacks, using a git-friendly TOML format";
     homepage = "https://packwiz.infra.link/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ infinidoge ];
+    maintainers = with lib.maintainers; [
+      infinidoge
+      bddvlpr
+    ];
     mainProgram = "packwiz";
   };
 }
