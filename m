From: "Bogdan Burlacu" <bogdan.burlacu@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tl-expected: 1.1.0 -> 1.3.1
Date: Sun, 17 May 2026 17:45:58 +0000
Message-ID: <521319.patch.d70097077155@nixpkgs.nixlore.dev>
In-Reply-To: <521319@nixpkgs.nixlore.dev>
References: <521319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521319/commits/d70097077155fd98623c264ca219facd2578d8d6
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tl-expected/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tl-expected/package.nix b/pkgs/by-name/tl/tl-expected/package.nix
index 040fab0ef9da..d982f2b7f3ec 100644
--- a/pkgs/by-name/tl/tl-expected/package.nix
+++ b/pkgs/by-name/tl/tl-expected/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tl-expected";
-  version = "1.1.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "TartanLlama";
     repo = "expected";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AuRU8VI5l7Th9fJ5jIc/6mPm0Vqbbt6rY8QCCNDOU50=";
+    hash = "sha256-+9M1++ZYaZNJGjEoI6+J8565R2wlznoDWW8MPrmCMoU=";
   };
 
   nativeBuildInputs = [ cmake ];
