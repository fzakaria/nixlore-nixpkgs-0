From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quadprogpp: set __structuredAttrs and strictDeps
Date: Sat, 18 Apr 2026 15:10:53 +0000
Message-ID: <511169.patch.ed69ea457f41@nixpkgs.nixlore.dev>
In-Reply-To: <511169@nixpkgs.nixlore.dev>
References: <511169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511169/commits/ed69ea457f411856748b95bd84b321f88696398a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quadprogpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qu/quadprogpp/package.nix b/pkgs/by-name/qu/quadprogpp/package.nix
index 50861e076df6..037c6665d163 100644
--- a/pkgs/by-name/qu/quadprogpp/package.nix
+++ b/pkgs/by-name/qu/quadprogpp/package.nix
@@ -8,6 +8,8 @@
 stdenv.mkDerivation {
   pname = "quadprogpp";
   version = "1.2.2-unstable-2025-12-03";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "liuq";
