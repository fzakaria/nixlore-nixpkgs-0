From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.mcpadapt: add crewai to optinal-dependencies
Date: Wed, 04 Feb 2026 08:20:59 +0000
Message-ID: <486854.patch.9ffea34b6db7@nixpkgs.nixlore.dev>
In-Reply-To: <486854@nixpkgs.nixlore.dev>
References: <486854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486854/commits/9ffea34b6db722d7e75d9783134ca67ebd394188
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpadapt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcpadapt/default.nix b/pkgs/development/python-modules/mcpadapt/default.nix
index 56044600bc1d..d392480d2b39 100644
--- a/pkgs/development/python-modules/mcpadapt/default.nix
+++ b/pkgs/development/python-modules/mcpadapt/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  crewai,
   fetchFromGitHub,
   hatchling,
   jsonref,
@@ -41,7 +42,7 @@ buildPythonPackage (finalAttrs: {
       torchaudio
       soundfile
     ];
-    # crewai = [ crewai ];
+    crewai = [ crewai ];
     langchain = [
       langchain
       # langchain-anthropic
