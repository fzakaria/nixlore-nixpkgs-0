From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaldi: 0-unstable-2025-04-28 -> 0-unstable-2025-07-22
Date: Sat, 26 Jul 2025 05:17:40 +0000
Message-ID: <428517.patch.1ab2936a5448@nixpkgs.nixlore.dev>
In-Reply-To: <428517@nixpkgs.nixlore.dev>
References: <428517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428517/commits/1ab2936a54482b20f326ca275c655a5a651d6134
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaldi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index fcc52fd518c8..02e1cf3a9c77 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -19,13 +19,13 @@
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
-  version = "0-unstable-2025-04-28";
+  version = "0-unstable-2025-07-22";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "4b2bce7ffbb5777c40056784f7b6296037cebf29";
-    sha256 = "sha256-51IY07zasifeCMpW5RZ5x97JComBEddILwGpz/osEDs=";
+    rev = "f4007661023b98b8081fd875029f0dee62242fd1";
+    sha256 = "sha256-DTXS+QUQOjfkus7lsjUfiQ6ScDkrBM8gaiLRP9yueTQ=";
   };
 
   cmakeFlags = [
