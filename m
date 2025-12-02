From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.9-unstable-2025-11-24 -> 3.2.9-unstable-2025-12-01
Date: Tue, 02 Dec 2025 05:31:38 +0000
Message-ID: <467025.patch.eb6c18ed1fb7@nixpkgs.nixlore.dev>
In-Reply-To: <467025@nixpkgs.nixlore.dev>
References: <467025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467025/commits/eb6c18ed1fb76dd27376315c32e4ce669ee064da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index 3942c61cccb8..2193cca056ca 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.9-unstable-2025-11-24";
+  version = "3.2.9-unstable-2025-12-01";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "7ce989622852c76b10eeb621df17a345e90d92d5";
-    hash = "sha256-/B4kN+XyCbujZDosnDFO5+c6fmAOIHHZPPil2lUm0QQ=";
+    rev = "e76a6921b3295d34066f5ceedad9d3604b0354c3";
+    hash = "sha256-BwxooUtblNa9fdZ62hgxh6RU0g1reCJrEMV77A8Y9dQ=";
   };
 
   nativeBuildInputs = [
