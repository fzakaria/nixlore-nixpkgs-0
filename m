From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgmatic: 2.0.9 -> 2.0.10
Date: Fri, 31 Oct 2025 13:10:30 +0000
Message-ID: <457240.patch.5f0b5e8a46d7@nixpkgs.nixlore.dev>
In-Reply-To: <457240@nixpkgs.nixlore.dev>
References: <457240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457240/commits/5f0b5e8a46d7995fc495e621544611bb482120f9
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://projects.torsion.org/borgmatic-collective/borgmatic/releases/tag/2.0.10
for the upstream release notes
---
 pkgs/by-name/bo/borgmatic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
index 26a9b78ba809..a8516fc747fd 100644
--- a/pkgs/by-name/bo/borgmatic/package.nix
+++ b/pkgs/by-name/bo/borgmatic/package.nix
@@ -15,12 +15,12 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "borgmatic";
-  version = "2.0.9";
+  version = "2.0.10";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-St4ZaZOgJhdMWr75V5OJAt/4JgOkvkCMmpYpn2mbxh0=";
+    hash = "sha256-r0mHOe42UcjcQNgmZmipP44aG6CTe4ggBZ4j8ZzIzFg=";
   };
 
   passthru.updateScript = nix-update-script { };
