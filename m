From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anarchism: 15.3-1 -> 15.3-4
Date: Mon, 28 Sep 2026 11:00:22 +0000
Message-ID: <567829.patch.e07e56fa5c42@nixpkgs.nixlore.dev>
In-Reply-To: <567829@nixpkgs.nixlore.dev>
References: <567829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567829/commits/e07e56fa5c42a8c78ab17ba460e2120f8a0bdbd7
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anarchism/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anarchism/package.nix b/pkgs/by-name/an/anarchism/package.nix
index c4b12ca509f5..63b7e8138933 100644
--- a/pkgs/by-name/an/anarchism/package.nix
+++ b/pkgs/by-name/an/anarchism/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "anarchism";
-  version = "15.3-1";
+  version = "15.3-4";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "anarchism";
     rev = "debian/${finalAttrs.version}";
-    sha256 = "04ylk0y5b3jml2awmyz7m1hnymni8y1n83m0k6ychdh0px8frhm5";
+    hash = "sha256-F3Mb/ulZQ4pRicqpilAhGwboDE9uAMdqzj7ziUhE1ik=";
   };
 
   postPatch = ''
