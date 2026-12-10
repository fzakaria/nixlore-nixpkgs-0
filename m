From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbyak: 7.46 -> 7.47
Date: Thu, 10 Dec 2026 18:34:00 +0000
Message-ID: <600454.patch.4a0aaa9873fe@nixpkgs.nixlore.dev>
In-Reply-To: <600454@nixpkgs.nixlore.dev>
References: <600454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600454/commits/4a0aaa9873fe6db4b8a4422feb35dd7ced72f392
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbyak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
index 28a7be61066b..b7e8d1d354cf 100644
--- a/pkgs/by-name/xb/xbyak/package.nix
+++ b/pkgs/by-name/xb/xbyak/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbyak";
-  version = "7.46";
+  version = "7.47";
 
   src = fetchFromGitHub {
     owner = "herumi";
     repo = "xbyak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-59SKKSyOxvPYmR1rn7rxCwm9LAUlwRCi2FcrYQbhOmE=";
+    hash = "sha256-IJwuTdGo0hIrkVM1aZdFQdrjr+LdtOGQIc89wSfW3Q4=";
   };
 
   nativeBuildInputs = [ cmake ];
