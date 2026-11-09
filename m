From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: 3.22.5 -> 3.22.6
Date: Mon, 09 Nov 2026 05:49:05 +0000
Message-ID: <585269.patch.0ceb4c69e151@nixpkgs.nixlore.dev>
In-Reply-To: <585269@nixpkgs.nixlore.dev>
References: <585269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585269/commits/0ceb4c69e151021275c0314b5343a0fb92bdb4b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index a20660a3d0d1..68cd59bfd646 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unityhub";
-  version = "3.22.5";
+  version = "3.22.6";
 
   src = fetchurl {
     url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${finalAttrs.version}-amd64.deb";
-    hash = "sha256-+/cR+388r/EBXFB8HrX3HRx5YGUilC8h5xYxRlUyHUM=";
+    hash = "sha256-8Ws0QcalBiJF7vSQQVECtl0gNMSRZY8LVLlsu6CB92g=";
   };
 
   nativeBuildInputs = [
