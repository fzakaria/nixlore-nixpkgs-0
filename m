From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.8.0 -> 26.8.1
Date: Sun, 30 Aug 2026 12:54:17 +0000
Message-ID: <558019.patch.8664dcbdb22c@nixpkgs.nixlore.dev>
In-Reply-To: <558019@nixpkgs.nixlore.dev>
References: <558019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558019/commits/8664dcbdb22c78e4717dba827045df099642424a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 557f44f88393..a609876aea01 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.8.0";
+  version = "26.8.1";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-CKseRQjbCadEkmDHXhB26twTHGvdGA+JOzD7XqNyVoo=";
+    sha256 = "sha256-CRLYiMNpY7eEClWYqgEuFzo0LHA15UU3S6Umbggtkoc=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
