From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivy: 1.7.3 -> 1.7.7
Date: Fri, 22 Aug 2025 08:13:30 +0000
Message-ID: <435814.patch.381d2c396014@nixpkgs.nixlore.dev>
In-Reply-To: <435814@nixpkgs.nixlore.dev>
References: <435814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435814/commits/381d2c3960142175a4a5be9daefc901b653a1f49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archivy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archivy/package.nix b/pkgs/by-name/ar/archivy/package.nix
index d653960ed152..cd9c0842e59d 100644
--- a/pkgs/by-name/ar/archivy/package.nix
+++ b/pkgs/by-name/ar/archivy/package.nix
@@ -24,12 +24,12 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "archivy";
-  version = "1.7.3";
+  version = "1.7.7";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ns1Y0DqqnTAQMEt+oBJ/P2gqKqPsX9P3/Z4561qzuns";
+    hash = "sha256-XFzWD4KAW5jt5BwXZvO0iZdJKpzC6dRkxNLv5N8XUfc=";
   };
 
   build-system = with py.pkgs; [
