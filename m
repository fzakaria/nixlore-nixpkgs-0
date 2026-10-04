From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] indilib: 2.2.4.2 -> 2.2.5
Date: Sun, 04 Oct 2026 15:19:56 +0000
Message-ID: <570189.patch.ceaf1e9f210f@nixpkgs.nixlore.dev>
In-Reply-To: <570189@nixpkgs.nixlore.dev>
References: <570189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570189/commits/ceaf1e9f210fc654d01a9f58d7af87c30b9cdd4e
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 40584308c4c4..657a37eccfeb 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "indilib";
-  version = "2.2.4.2";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "indilib";
     repo = "indi";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DISO8UHrH0cjXe+xTAOdFRce61tOk0SS/CAdsen9cXA=";
+    hash = "sha256-3MA1+KfsxO5aV06/dRrPF/5u0p58vq6czX3Brtvd/AU=";
   };
 
   nativeBuildInputs = [
