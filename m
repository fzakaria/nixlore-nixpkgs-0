From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.12-unstable-2026-09-06 -> 3.2.12-unstable-2026-10-15
Date: Wed, 21 Oct 2026 08:27:50 +0000
Message-ID: <576739.patch.cb59dc3669c3@nixpkgs.nixlore.dev>
In-Reply-To: <576739@nixpkgs.nixlore.dev>
References: <576739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576739/commits/cb59dc3669c3ef1885dfd7d3a08b0006b25fe2ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index 7855ee121bea..88d309d7fb40 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -26,13 +26,13 @@ in
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.12-unstable-2026-09-06";
+  version = "3.2.12-unstable-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "351fd983fa986423c1825c87128691c27e0817aa";
-    hash = "sha256-WfDUlF2+tL/EVSLR2U0Pgh8180OClDT1tLlavpFVydw=";
+    rev = "4ff634d4698383a14e1ff3c1e610ed10cab666c6";
+    hash = "sha256-fIYsW4AYJXLOGUXIpb3AACAZl1UHqtEaxojiqc1Fxpo=";
   };
 
   nativeBuildInputs = [
