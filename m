From: "Val Packett" <val@packett.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sommelier: 126.0 -> 138.0
Date: Fri, 29 Aug 2025 03:52:03 +0000
Message-ID: <438115.patch.25e7b4d058bd@nixpkgs.nixlore.dev>
In-Reply-To: <438115@nixpkgs.nixlore.dev>
References: <438115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438115/commits/25e7b4d058bd324a4b4692a9d13b8c6445725223
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sommelier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sommelier/package.nix b/pkgs/by-name/so/sommelier/package.nix
index bf7b4d1f6933..08ad5a6c5655 100644
--- a/pkgs/by-name/so/sommelier/package.nix
+++ b/pkgs/by-name/so/sommelier/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "sommelier";
-  version = "126.0";
+  version = "138.0";
 
   src = fetchzip rec {
     url = "https://chromium.googlesource.com/chromiumos/platform2/+archive/${passthru.rev}/vm_tools/sommelier.tar.gz";
-    passthru.rev = "fd3798efe23f2edbc48f86f2fbd82ba5059fd875";
+    passthru.rev = "85a947e4c5cf8cb006e9db619484db11b567f0fe";
     stripRoot = false;
-    sha256 = "BmWZnMcK7IGaEAkVPulyb3hngsmuI0D1YtQEbqMjV5c=";
+    sha256 = "r75LHH1PRa2uhIUviE1MjD/m3HxyeDz9iVuZ/MHEXgk=";
   };
 
   nativeBuildInputs = [
