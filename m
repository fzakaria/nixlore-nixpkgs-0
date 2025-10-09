From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gbforth: unstable-2023-03-02 -> unstable-2025-10-08
Date: Thu, 09 Oct 2025 02:55:39 +0000
Message-ID: <450154.patch.3f149887de98@nixpkgs.nixlore.dev>
In-Reply-To: <450154@nixpkgs.nixlore.dev>
References: <450154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450154/commits/3f149887de98e7cc32fdb115066c61ccc2ba7a9d
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbforth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
index 0d0f42616725..588ebc885418 100644
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ b/pkgs/by-name/gb/gbforth/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "gbforth";
-  version = "unstable-2023-03-02";
+  version = "unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "ams-hackers";
     repo = "gbforth";
-    rev = "428fcf5054fe301e90ac74b1d920ee3ecc375b5b";
-    hash = "sha256-v1bdwT15Wg1VKpo74Cc3tsTl1uOKvKdlHWtbZkJ/qbA=";
+    rev = "39ec80520bf7bedf881eca01909cc9eeb7334a60";
+    hash = "sha256-3Zky+ZKA0FPhO1l5pFdmDQgdwvvO3QgPGsgVracY5xw=";
   };
 
   nativeBuildInputs = [
