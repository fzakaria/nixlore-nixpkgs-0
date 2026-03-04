From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: remove not spec-compliant icon location
Date: Wed, 04 Mar 2026 00:11:48 +0000
Message-ID: <496394.patch.7a2341904e1e@nixpkgs.nixlore.dev>
In-Reply-To: <496394@nixpkgs.nixlore.dev>
References: <496394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496394/commits/7a2341904e1e1531898670149ec0edbba054c3cf
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index ebd01cd8c0c5..2db23a8950b9 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -36,7 +36,6 @@ python3.pkgs.buildPythonApplication {
     mkdir -p $out/share/icons
     cp -r setup/data/hicolor $out/share/icons
 
-    install -Dm644 setup/data/novelwriter.png -t $out/share/pixmaps
     install -Dm644 setup/data/novelwriter.desktop -t $out/share/applications
     install -Dm644 setup/data/x-novelwriter-project.xml -t $out/share/mime/packages
   '';
