From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: 0.27.0 -> 0.27.1
Date: Sat, 24 Oct 2026 21:34:23 +0000
Message-ID: <578511.patch.52d0c3322a3b@nixpkgs.nixlore.dev>
In-Reply-To: <578511@nixpkgs.nixlore.dev>
References: <578511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578511/commits/52d0c3322a3b75e5a4901f497c7f169060ca32cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 5ffb0bd331a4..a0019e5efd47 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftrace";
-  version = "0.27.0";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "bpftrace";
     repo = "bpftrace";
     rev = "v${version}";
-    hash = "sha256-wYDSx2WngWS4Ucj82hLO0G46tiXhqskhMjmv7NuUVfw=";
+    hash = "sha256-3Sp/rDPEHmew3PI1AdK+8guDyuBlh2bxumOGsV7CR+A=";
   };
 
   buildInputs = with llvmPackages; [
