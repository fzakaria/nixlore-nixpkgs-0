From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gepetto-viewer: mark as broken for now
Date: Wed, 14 Jan 2026 11:13:31 +0000
Message-ID: <480008.patch.9543a8a4c0d4@nixpkgs.nixlore.dev>
In-Reply-To: <480008@nixpkgs.nixlore.dev>
References: <480008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480008/commits/9543a8a4c0d4bf6fe4f8ac03fa68b739ec2bc9a6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update for Qt6 require a bit of work
---
 pkgs/by-name/ge/gepetto-viewer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
index 9b6c5c36a10e..b664c78c236c 100644
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer/package.nix
@@ -120,6 +120,7 @@ let
       maintainers = [ lib.maintainers.nim65s ];
       mainProgram = "gepetto-gui";
       platforms = lib.platforms.unix;
+      broken = true; # TODO @nim65s
     };
   });
 in
