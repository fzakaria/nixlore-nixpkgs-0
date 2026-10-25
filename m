From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: change license to gpl2Plus, adopt
Date: Sun, 25 Oct 2026 15:28:23 +0000
Message-ID: <578855.patch.26ec61fd5ddd@nixpkgs.nixlore.dev>
In-Reply-To: <578855@nixpkgs.nixlore.dev>
References: <578855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578855/commits/26ec61fd5ddd8b52af98bf08a474fdd4f25ee386
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scilab-bin/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 1dd71cc5678b..c83af1a9df19 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -70,8 +70,9 @@ let
       "x86_64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "scilab";
+    maintainers = with lib.maintainers; [ VZstless ];
     changelog = "https://help.scilab.org/docs/${version}/en_US/CHANGES.html";
   };
 
