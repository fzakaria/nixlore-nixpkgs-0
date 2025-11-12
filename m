From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cyclonedx-python: move ownership to ctrl-os team
Date: Wed, 12 Nov 2025 13:16:35 +0000
Message-ID: <460921.patch.fc7a7d277207@nixpkgs.nixlore.dev>
In-Reply-To: <460921@nixpkgs.nixlore.dev>
References: <460921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460921/commits/fc7a7d2772072e29ee2eb8da446fc50169c8e0f7
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-python/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cy/cyclonedx-python/package.nix b/pkgs/by-name/cy/cyclonedx-python/package.nix
index 0c7041c6f0b0..7001e6e3ade6 100644
--- a/pkgs/by-name/cy/cyclonedx-python/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-python/package.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/CycloneDX/cyclonedx-python";
     changelog = "https://github.com/CycloneDX/cyclonedx-python/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.cyberus ];
+    teams = [ lib.teams.ctrl-os ];
     mainProgram = "cyclonedx-py";
   };
 }
