From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcpdirect: 9.0.2.45 -> 9.2.1.5
Date: Thu, 03 Dec 2026 10:09:30 +0000
Message-ID: <597010.patch.0867b59201c9@nixpkgs.nixlore.dev>
In-Reply-To: <597010@nixpkgs.nixlore.dev>
References: <597010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597010/commits/0867b59201c935be48d804664be66b70804873d5
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcpdirect/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcpdirect/package.nix b/pkgs/by-name/tc/tcpdirect/package.nix
index 79576ad7f320..0bfdd8bc2d25 100644
--- a/pkgs/by-name/tc/tcpdirect/package.nix
+++ b/pkgs/by-name/tc/tcpdirect/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcpdirect";
-  version = "9.0.2.45";
+  version = "9.2.1.5";
 
   src = fetchFromGitHub {
     owner = "Xilinx-CNS";
     repo = "tcpdirect";
     rev = "tcpdirect-${finalAttrs.version}";
-    hash = "sha256-7VQwep078hXdXE4pqGUe2CLqnPdDuWupcyuC+NCM5Ms=";
+    hash = "sha256-/sZxpi1/gh0PD70Cai1opyvCJxSzQTqllLf5KCr7Ht8=";
   };
 
   nativeBuildInputs = [
