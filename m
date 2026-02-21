From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2026-02-10 -> 0-unstable-2026-02-15
Date: Sat, 21 Feb 2026 13:20:40 +0000
Message-ID: <492769.patch.869a7426f121@nixpkgs.nixlore.dev>
In-Reply-To: <492769@nixpkgs.nixlore.dev>
References: <492769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492769/commits/869a7426f12117adedbb7add0694d84307cf9617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index 58e0967616c9..0417f1aa4a11 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2026-02-10";
+  version = "0-unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "5fe1940275d04432da841896bac0a66cc2375551";
-    hash = "sha256-Oj8VP9rJXHQYP3aV8sm+XbyHXLvmC+7e+OGy5YQqFzQ=";
+    rev = "64a88ed1d8abb2e2b17a938a5ce7c1b66dabb695";
+    hash = "sha256-NC0V5KsYNyJ/hrgAkz6oTCwQmZ8eCWNSOUl+dyTKfJk=";
   };
 
   nativeBuildInputs = [
