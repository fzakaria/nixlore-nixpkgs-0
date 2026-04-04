From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asmjit: 0-unstable-2026-02-15 -> 0-unstable-2026-03-26
Date: Sat, 04 Apr 2026 09:35:32 +0000
Message-ID: <506549.patch.e7b2c8cdf395@nixpkgs.nixlore.dev>
In-Reply-To: <506549@nixpkgs.nixlore.dev>
References: <506549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506549/commits/e7b2c8cdf395728dceb8ec8a4023e057900e7a5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asmjit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asmjit/package.nix b/pkgs/by-name/as/asmjit/package.nix
index 0417f1aa4a11..ca0c8353e7e3 100644
--- a/pkgs/by-name/as/asmjit/package.nix
+++ b/pkgs/by-name/as/asmjit/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "asmjit";
-  version = "0-unstable-2026-02-15";
+  version = "0-unstable-2026-03-26";
 
   src = fetchFromGitHub {
     owner = "asmjit";
     repo = "asmjit";
-    rev = "64a88ed1d8abb2e2b17a938a5ce7c1b66dabb695";
-    hash = "sha256-NC0V5KsYNyJ/hrgAkz6oTCwQmZ8eCWNSOUl+dyTKfJk=";
+    rev = "0bd5787b54b575ed94bf32ac452153b34385c514";
+    hash = "sha256-mBnpoTG2c6RrTjOYSIeIANQKE6Uvd3/dnBGDnw3AfSA=";
   };
 
   nativeBuildInputs = [
