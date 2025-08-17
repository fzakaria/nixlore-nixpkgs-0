From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] easycrypt: 2025.03 -> 2025.08
Date: Sun, 17 Aug 2025 17:03:34 +0000
Message-ID: <434509.patch.6c1a96bac08c@nixpkgs.nixlore.dev>
In-Reply-To: <434509@nixpkgs.nixlore.dev>
References: <434509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434509/commits/6c1a96bac08c8d265f8c79be6f0c7ecf3a2bb3f7
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1e49992a90651e041d5ea767b8536b75ec6715f)
---
 pkgs/applications/science/logic/easycrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/easycrypt/default.nix b/pkgs/applications/science/logic/easycrypt/default.nix
index 8f349b5dd174..629d5faea395 100644
--- a/pkgs/applications/science/logic/easycrypt/default.nix
+++ b/pkgs/applications/science/logic/easycrypt/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "easycrypt";
-  version = "2025.03";
+  version = "2025.08";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = "r${version}";
-    hash = "sha256-Z6JaqR0BocEhDuof929HOvzWu6C77CAqeuYYY2PXvrs=";
+    hash = "sha256-WUms6hh7T5/gxRLFvbJQiT1ErLr8KFilFNOMTT/fIyY=";
   };
 
   nativeBuildInputs =
