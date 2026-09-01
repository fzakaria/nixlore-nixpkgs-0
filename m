From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tennix: 1.3.4 -> 1.3.5
Date: Tue, 01 Sep 2026 09:43:05 +0000
Message-ID: <558739.patch.790c31458803@nixpkgs.nixlore.dev>
In-Reply-To: <558739@nixpkgs.nixlore.dev>
References: <558739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558739/commits/790c3145880351bc6abaf0e5458787a0c4c457ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tennix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tennix/package.nix b/pkgs/by-name/te/tennix/package.nix
index 5bb9e9e4dad7..9d35806a3a92 100644
--- a/pkgs/by-name/te/tennix/package.nix
+++ b/pkgs/by-name/te/tennix/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tennix";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchgit {
     url = "git://repo.or.cz/tennix.git";
     tag = "tennix-${finalAttrs.version}";
-    hash = "sha256-siGfnpZPMYMTgYzaPVhNXEuA/OSWmEl891cLhvgGr7o=";
+    hash = "sha256-QKCk7K8uBjk1ybl0yadxuMymDI+yM+3FcrQTSMsjdOE=";
   };
 
   nativeBuildInputs = [ which ];
