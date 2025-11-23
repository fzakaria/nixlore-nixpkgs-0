From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iterfzf: limit to linux
Date: Sun, 23 Nov 2025 12:40:33 +0000
Message-ID: <464250.patch.80d3a31d031a@nixpkgs.nixlore.dev>
In-Reply-To: <464250@nixpkgs.nixlore.dev>
References: <464250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464250/commits/80d3a31d031aa36820d60179c7fb7e5d24ccea5c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iterfzf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index 31340602e1ed..a5fa4ce62614 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/dahlia/iterfzf/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 }
