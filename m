From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radsecproxy: 1.11.4 -> 1.11.5
Date: Fri, 13 Nov 2026 22:25:32 +0000
Message-ID: <587867.patch.193db3ef6b60@nixpkgs.nixlore.dev>
In-Reply-To: <587867@nixpkgs.nixlore.dev>
References: <587867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587867/commits/193db3ef6b605d5cd5899a507de4670572fba05a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radsecproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radsecproxy/package.nix b/pkgs/by-name/ra/radsecproxy/package.nix
index 1319a7908505..e1d29c798c47 100644
--- a/pkgs/by-name/ra/radsecproxy/package.nix
+++ b/pkgs/by-name/ra/radsecproxy/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "radsecproxy";
-  version = "1.11.4";
+  version = "1.11.5";
 
   src = fetchFromGitHub {
     owner = "radsecproxy";
     repo = "radsecproxy";
     tag = finalAttrs.version;
-    hash = "sha256-RaDFfHNbifafa0sYr91/pjx6qetdoSLfSziI+PHIbpQ=";
+    hash = "sha256-jDqBFLllqI3qIFtBI6IjdzdzEAsf7AvI0ViAtHR6poA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
