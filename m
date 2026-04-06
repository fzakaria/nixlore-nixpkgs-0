From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indilib: 2.1.9 -> 2.2.0
Date: Mon, 06 Apr 2026 09:52:16 +0000
Message-ID: <507226.patch.8f58e66f15fb@nixpkgs.nixlore.dev>
In-Reply-To: <507226@nixpkgs.nixlore.dev>
References: <507226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507226/commits/8f58e66f15fb078399102a9b9b628520160fd5d0
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index ac1ec4c381f9..a4b8a21ca9dc 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.1.9";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L3qZ1VgL4J4TYYdgeSrWuVC2Xy+iBxIU9GBx8cllm1o=";
+    hash = "sha256-XTb+etafMRTP/Arb087s+kZoqFT50RT1fpVDeHaGdmY=";
   };
 
   nativeBuildInputs = [
