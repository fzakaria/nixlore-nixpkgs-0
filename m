From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder: 5.7.0 -> 5.7.4
Date: Sat, 04 Oct 2025 09:36:58 +0000
Message-ID: <448484.patch.9c1c43cc9aa5@nixpkgs.nixlore.dev>
In-Reply-To: <448484@nixpkgs.nixlore.dev>
References: <448484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448484/commits/9c1c43cc9aa5e6cc52762845d9e150dd9355907c
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 2c2e70e2025d..59155f9b5926 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -28,12 +28,12 @@
 
 stdenv.mkDerivation rec {
   pname = "gpu-screen-recorder";
-  version = "5.7.0";
+  version = "5.7.4";
 
   src = fetchgit {
     url = "https://repo.dec05eba.com/${pname}";
     tag = version;
-    hash = "sha256-1F4j62wqF+C6eA5ECCjqCoY8+DINBPVKnsWQi6GF2Us=";
+    hash = "sha256-X1yvVmjKYUnwdsRC0kY+R1kEuUq6SB1bKhpHWnBvIho=";
   };
 
   nativeBuildInputs = [
