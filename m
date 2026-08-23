From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tecoc: 0-unstable-2023-06-21 -> 0-unstable-2026-08-21
Date: Sun, 23 Aug 2026 18:38:15 +0000
Message-ID: <555819.patch.d33de1897bc8@nixpkgs.nixlore.dev>
In-Reply-To: <555819@nixpkgs.nixlore.dev>
References: <555819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555819/commits/d33de1897bc8f0ecde8b32c31874b4ee179673b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tecoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tecoc/package.nix b/pkgs/by-name/te/tecoc/package.nix
index 0f6fe64a7e8f..5aa214656277 100644
--- a/pkgs/by-name/te/tecoc/package.nix
+++ b/pkgs/by-name/te/tecoc/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tecoc";
-  version = "0-unstable-2023-06-21";
+  version = "0-unstable-2026-08-21";
 
   src = fetchFromGitHub {
     owner = "blakemcbride";
     repo = "TECOC";
-    rev = "b4a96395a18c7e64ccaef0e25fdde3b7ef33ac4b";
-    hash = "sha256-KTOGsTtxJh2sneU2VoDNUHcL3m8zt+3rBZTDvK1n02A=";
+    rev = "c18a5ea95591994d36535d603e098836c6b86b7a";
+    hash = "sha256-oseX2benqPEIxT5DDkNYmfIeTQMtEwuKx5g91BXDAK8=";
   };
 
   patches = [
