From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iprange: 2.0.0 -> 2.1.1
Date: Sat, 20 Jun 2026 14:37:39 +0000
Message-ID: <533628.patch.600cdd6fb9fe@nixpkgs.nixlore.dev>
In-Reply-To: <533628@nixpkgs.nixlore.dev>
References: <533628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533628/commits/600cdd6fb9fe7975fb536bca40a509d1e9cefe8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iprange/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iprange/package.nix b/pkgs/by-name/ip/iprange/package.nix
index be730bfed9ca..771ca558c9d8 100644
--- a/pkgs/by-name/ip/iprange/package.nix
+++ b/pkgs/by-name/ip/iprange/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iprange";
-  version = "2.0.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "firehol";
     repo = "iprange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/rNM/5SmqpNX/yM/9EZdRYsXxgbPLp7+SL/RDtKo3+0=";
+    hash = "sha256-vmGJaDwduieMhYpNy3sunrTARgRMz24h/jT/cGSh14Y=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
