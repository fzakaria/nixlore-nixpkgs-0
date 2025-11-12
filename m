From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] djot-js: add rpqt as maintainer
Date: Wed, 12 Nov 2025 21:07:34 +0000
Message-ID: <461044.patch.c80f82f9140b@nixpkgs.nixlore.dev>
In-Reply-To: <461044@nixpkgs.nixlore.dev>
References: <461044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461044/commits/c80f82f9140ba8b46aa64142ce931906245af42c
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djot-js/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dj/djot-js/package.nix b/pkgs/by-name/dj/djot-js/package.nix
index dd93707fbf41..a04ec1d68e40 100644
--- a/pkgs/by-name/dj/djot-js/package.nix
+++ b/pkgs/by-name/dj/djot-js/package.nix
@@ -31,7 +31,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/jgm/djot.js";
     changelog = "https://github.com/jgm/djot.js/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ rpqt ];
     mainProgram = "djot";
   };
 }
