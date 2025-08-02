From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtgreet: 2.0.3.95 -> 2.0.4
Date: Sat, 02 Aug 2025 15:13:44 +0000
Message-ID: <430401.patch.b37b3a02d065@nixpkgs.nixlore.dev>
In-Reply-To: <430401@nixpkgs.nixlore.dev>
References: <430401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430401/commits/b37b3a02d06581019c324c2094cb751a2a1c22a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14714421da278f0c6eefa1b7d3a4c0ba900102ba)
---
 pkgs/applications/display-managers/greetd/qtgreet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
index 6a55cd307b1b..40068bec30ec 100644
--- a/pkgs/applications/display-managers/greetd/qtgreet.nix
+++ b/pkgs/applications/display-managers/greetd/qtgreet.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtgreet";
-  version = "2.0.3.95";
+  version = "2.0.4";
 
   src = fetchFromGitLab {
     owner = "marcusbritanicus";
