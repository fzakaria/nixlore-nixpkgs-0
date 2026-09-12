From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] rauthy: pin verified 0.37.1 source hash
Date: Sat, 12 Sep 2026 12:36:45 +0000
Message-ID: <562580.patch.a9ed12f6c1b2@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580/commits/a9ed12f6c1b29bdec3c005e0b10a489b2b15dfd7
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the exact-head fixed-output result from hosted nixpkgs-review-gha run 37751882424, job 113237384956. The npm and Cargo hashes remain in draft preparation; this commit does not claim package qualification.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 pkgs/by-name/ra/rauthy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 548b2ef31be5..a6506e8d7898 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "sebadob";
     repo = "rauthy";
     rev = "v${finalAttrs.version}";
-    hash = lib.fakeHash;
+    hash = "sha256-Q++LR9ojdpsn/fAbGnOOxz+auZb9u6TVaM750X8f1gc=";
   };
 
   nativeBuildInputs = [
