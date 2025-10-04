From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gogdl: add maintainer
Date: Sat, 04 Oct 2025 00:49:18 +0000
Message-ID: <448386.patch.072a35019f44@nixpkgs.nixlore.dev>
In-Reply-To: <448386@nixpkgs.nixlore.dev>
References: <448386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448386/commits/072a35019f44cae655d8d127367f90e8b5bbaf06
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogdl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
index b8c1d82f0b15..89485c76662a 100644
--- a/pkgs/by-name/go/gogdl/package.nix
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "gogdl";
     homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
     license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ iedame ];
   };
 
   # Upstream no longer create git tags when bumping the version, so we have to
