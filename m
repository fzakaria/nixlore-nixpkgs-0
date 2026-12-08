From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.fereg: fix build
Date: Tue, 08 Dec 2026 10:39:22 +0000
Message-ID: <599171.patch.dcb72f47bd75@nixpkgs.nixlore.dev>
In-Reply-To: <599171@nixpkgs.nixlore.dev>
References: <599171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599171/commits/dcb72f47bd7508f377e7cf23292aa7588dadc79c
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..6db7471bbdc2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -732,6 +732,10 @@ let
       cargo
       rustc
     ];
+    fereg = with pkgs; [
+      cargo
+      rustc
+    ];
     fftw = [ pkgs.pkg-config ];
     fftwtools = [ pkgs.pkg-config ];
     fingerPro = [ pkgs.gsl ]; # for gsl-config via RcppGSL
