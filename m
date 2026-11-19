From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiddl: add yuri-becker to maintainers
Date: Thu, 19 Nov 2026 20:49:23 +0000
Message-ID: <590591.patch.3cb12f825fef@nixpkgs.nixlore.dev>
In-Reply-To: <590591@nixpkgs.nixlore.dev>
References: <590591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590591/commits/3cb12f825fef6aa5610cbe52d5f4167dea5901dd
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
index 4f830cbd0443..32b7e8753696 100644
--- a/pkgs/by-name/ti/tiddl/package.nix
+++ b/pkgs/by-name/ti/tiddl/package.nix
@@ -44,6 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/oskvr37/tiddl";
     license = lib.licenses.asl20;
     mainProgram = "tiddl";
-    maintainers = [ lib.maintainers.quantenzitrone ];
+    maintainers = with lib.maintainers; [
+      quantenzitrone
+      yuri-becker
+    ];
   };
 })
