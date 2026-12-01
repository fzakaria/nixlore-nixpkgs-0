From: "Julian Dannenberg" <julian@juhefa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] peergos: 1.43.0 -> 1.45.0
Date: Tue, 01 Dec 2026 13:46:25 +0000
Message-ID: <596115.patch.2328563a20d8@nixpkgs.nixlore.dev>
In-Reply-To: <596115@nixpkgs.nixlore.dev>
References: <596115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596115/commits/2328563a20d825f22e7acb59d56300e213500533
X-GitHub-Login: jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index 9062f0115751..473d488451c1 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.43.0";
+  version = "1.45.0";
 
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-kZZ6h7x/3DpeB5tl44fARcXc0okbjOKONDhVx2IzHr0=";
+    hash = "sha256-0rQa3nlQYYlxOB9uv135Mj9KEJhMHFLTUYNHP/zd7So=";
     fetchSubmodules = true;
   };
 
