From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2026-01-03 -> 0-unstable-2026-02-10
Date: Fri, 13 Feb 2026 22:33:30 +0000
Message-ID: <490245.patch.d1c1250023f4@nixpkgs.nixlore.dev>
In-Reply-To: <490245@nixpkgs.nixlore.dev>
References: <490245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490245/commits/d1c1250023f430325c3a97cafd18fa44668a9c82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index abe474d92140..58e0967616c9 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2026-01-03";
+  version = "0-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "f64c90818ff2ef87ec4f73f44d0a7e73fbff3229";
-    hash = "sha256-+tDWV25KxC+0hhnyC/9b7ixpP7PZsUHzTZB8KmpWtO8=";
+    rev = "5fe1940275d04432da841896bac0a66cc2375551";
+    hash = "sha256-Oj8VP9rJXHQYP3aV8sm+XbyHXLvmC+7e+OGy5YQqFzQ=";
   };
 
   nativeBuildInputs = [
