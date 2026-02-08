From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrep: 1.48.3 -> 1.49.0
Date: Sun, 08 Feb 2026 08:00:34 +0000
Message-ID: <488241.patch.8e4b9356a5f5@nixpkgs.nixlore.dev>
In-Reply-To: <488241@nixpkgs.nixlore.dev>
References: <488241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488241/commits/8e4b9356a5f525f0163d01c95098a9293283bf5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngrep/package.nix b/pkgs/by-name/ng/ngrep/package.nix
index b29a1e025e64..f0968740595b 100644
--- a/pkgs/by-name/ng/ngrep/package.nix
+++ b/pkgs/by-name/ng/ngrep/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngrep";
-  version = "1.48.3";
+  version = "1.49.0";
 
   src = fetchFromGitHub {
     owner = "jpr5";
     repo = "ngrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2fYv9iLS+YLFLMjTpi/K4BLRSLTbkLGATlToA2ivrTo=";
+    hash = "sha256-qlzxtIsim7ABRwZ4lVQosH+EXkiIK3pb2Ug0OdMZrHs=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
