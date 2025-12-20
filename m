From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attemptoClex: 5133afe -> 6.5-090528
Date: Sat, 20 Dec 2025 17:10:13 +0000
Message-ID: <472753.patch.372c2aa6aa95@nixpkgs.nixlore.dev>
In-Reply-To: <472753@nixpkgs.nixlore.dev>
References: <472753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472753/commits/372c2aa6aa953e3c60dae1b2b7ea8a05168644c4
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/clex.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ape/clex.nix b/pkgs/applications/misc/ape/clex.nix
index 199871f35bdc..9a25efd7a5e0 100644
--- a/pkgs/applications/misc/ape/clex.nix
+++ b/pkgs/applications/misc/ape/clex.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "attempto-clex";
-  version = "5133afe";
+  version = "6.5-090528";
 
   src = fetchFromGitHub {
     owner = "Attempto";
     repo = "Clex";
     tag = version;
-    sha256 = "0p9s64g1jic213bwm6347jqckszgnni9szrrz31qjgaf32kf7nkp";
+    hash = "sha256-Oa1AMBaYpjd+U2k9lBnou4+4IgBwU8fojJ8bY9tf9ZE=";
   };
 
   installPhase = ''
