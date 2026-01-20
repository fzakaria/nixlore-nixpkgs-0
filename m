From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softhsm: 2.6.1 -> 2.7.0
Date: Tue, 20 Jan 2026 08:24:40 +0000
Message-ID: <481880.patch.59e727ff132d@nixpkgs.nixlore.dev>
In-Reply-To: <481880@nixpkgs.nixlore.dev>
References: <481880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481880/commits/59e727ff132d21f3a8ee0e3506a04539a759b56a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softhsm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index a048dff80619..840aac20bab2 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation rec {
 
   pname = "softhsm";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "softhsm";
     repo = "SoftHSMv2";
     rev = "${version}";
-    hash = "sha256-sx0ceVY795JbtKbQGAVFllB9UJfTdgd242d6c+s1tBw=";
+    hash = "sha256-gwqdgGCVPQwPkE6gFlZxZdk6Ln/qZn3CmMfbcLm9p04=";
   };
 
   nativeBuildInputs = [
