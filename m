From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:51:54 +0000
Message-ID: <594470.patch.32473f9fb30a@nixpkgs.nixlore.dev>
In-Reply-To: <594470@nixpkgs.nixlore.dev>
References: <594470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594470/commits/32473f9fb30a2f62e7f44f425e9c8fe5977e9886
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/co/code-cursor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 419426e61a34..fca3fe71ab02 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -85,6 +85,7 @@ in
     ]
     ++ lib.platforms.darwin;
     mainProgram = "cursor";
+    mainDarwinApp = "Cursor.app";
   };
 }).overrideAttrs
   (oldAttrs: {
