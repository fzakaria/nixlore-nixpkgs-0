From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glm_1_0_1: use tag and hash
Date: Sun, 31 May 2026 21:57:10 +0000
Message-ID: <526523.patch.1e68316353c5@nixpkgs.nixlore.dev>
In-Reply-To: <526523@nixpkgs.nixlore.dev>
References: <526523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526523/commits/1e68316353c5a8a46fd17ac33f2e1cd1e61f59ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glm/1_0_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glm/1_0_1.nix b/pkgs/by-name/gl/glm/1_0_1.nix
index 68ecba82fa53..a982e1a626e6 100644
--- a/pkgs/by-name/gl/glm/1_0_1.nix
+++ b/pkgs/by-name/gl/glm/1_0_1.nix
@@ -9,7 +9,7 @@ callPackage ./generic.nix rec {
   src = fetchFromGitHub {
     owner = "g-truc";
     repo = "glm";
-    rev = version;
-    sha256 = "sha256-GnGyzNRpzuguc3yYbEFtYLvG+KiCtRAktiN+NvbOICE=";
+    tag = version;
+    hash = "sha256-GnGyzNRpzuguc3yYbEFtYLvG+KiCtRAktiN+NvbOICE=";
   };
 }
