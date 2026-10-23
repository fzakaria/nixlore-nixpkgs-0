From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hellwal: 1.0.7 -> 1.0.9
Date: Fri, 23 Oct 2026 15:18:49 +0000
Message-ID: <577916.patch.75f605340a81@nixpkgs.nixlore.dev>
In-Reply-To: <577916@nixpkgs.nixlore.dev>
References: <577916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577916/commits/75f605340a812fe4bdaf1ed4af54dd9e4162c92e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hellwal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
index 2f8000cacf39..28bf5bf729a1 100644
--- a/pkgs/by-name/he/hellwal/package.nix
+++ b/pkgs/by-name/he/hellwal/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hellwal";
-  version = "1.0.7";
+  version = "1.0.9";
   src = fetchFromGitHub {
     owner = "danihek";
     repo = "hellwal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1oF+v3sEHf8DT7yLiWRYDppNx1LpiCNrm0IQ2IWIBLU=";
+    hash = "sha256-TD2PxBubYLMkdvPxXJb6xiDo33wnYmUDt7hbGePvFcM=";
   };
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
