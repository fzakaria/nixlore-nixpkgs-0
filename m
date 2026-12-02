From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cegui: add iedame to maintainers
Date: Wed, 02 Dec 2026 18:49:44 +0000
Message-ID: <596757.patch.17da19c996ce@nixpkgs.nixlore.dev>
In-Reply-To: <596757@nixpkgs.nixlore.dev>
References: <596757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596757/commits/17da19c996ce7c476649e50f2df97052412d152e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ce/cegui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index fb9230ad78aa..d6e02caff28e 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation {
     description = "C++ Library for creating GUIs";
     mainProgram = "CEGUISampleFramework-0.9999";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.unix;
   };
 }
