From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setconf: set license
Date: Tue, 05 May 2026 19:12:54 +0000
Message-ID: <516984.patch.304be79271cf@nixpkgs.nixlore.dev>
In-Reply-To: <516984@nixpkgs.nixlore.dev>
References: <516984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516984/commits/304be79271cf70a42db5da3cf12ac33de72e4b3b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/xyproto/setconf/blob/main/COPYING
---
 pkgs/by-name/se/setconf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/setconf/package.nix b/pkgs/by-name/se/setconf/package.nix
index 17acd52dcad0..275adf7f4b41 100644
--- a/pkgs/by-name/se/setconf/package.nix
+++ b/pkgs/by-name/se/setconf/package.nix
@@ -26,6 +26,7 @@ let
       changelog = "https://github.com/xyproto/setconf/releases/tag/${self.src.rev}";
       mainProgram = "setconf";
       maintainers = [ ];
+      license = lib.licenses.gpl2Only;
     };
   };
 in
