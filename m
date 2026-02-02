From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profile-cleaner: 2.45 -> 2.46
Date: Mon, 02 Feb 2026 12:38:23 +0000
Message-ID: <486269.patch.95896125ed52@nixpkgs.nixlore.dev>
In-Reply-To: <486269@nixpkgs.nixlore.dev>
References: <486269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486269/commits/95896125ed5264fcfa5ba93ee8fd61c66a425f03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/profile-cleaner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/profile-cleaner/package.nix b/pkgs/by-name/pr/profile-cleaner/package.nix
index f8c9bd840372..1d9f77898739 100644
--- a/pkgs/by-name/pr/profile-cleaner/package.nix
+++ b/pkgs/by-name/pr/profile-cleaner/package.nix
@@ -10,14 +10,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.45";
+  version = "2.46";
   pname = "profile-cleaner";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "profile-cleaner";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-10e1S+li7SXKJX2lETSdx84GavWqQYQqyLoBIVToTBI=";
+    sha256 = "sha256-gY6fmm6B6H7tg3xENnqaoy1QEMIf+a3k/C+JcnkyZwo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
