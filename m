From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbyak: 7.45 -> 7.46
Date: Mon, 30 Nov 2026 16:18:26 +0000
Message-ID: <595647.patch.3e46e714d31a@nixpkgs.nixlore.dev>
In-Reply-To: <595647@nixpkgs.nixlore.dev>
References: <595647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595647/commits/3e46e714d31a01ff157ee3ba8efa04294c393dde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbyak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xb/xbyak/package.nix b/pkgs/by-name/xb/xbyak/package.nix
index 251b2cb792af..28a7be61066b 100644
--- a/pkgs/by-name/xb/xbyak/package.nix
+++ b/pkgs/by-name/xb/xbyak/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xbyak";
-  version = "7.45";
+  version = "7.46";
 
   src = fetchFromGitHub {
     owner = "herumi";
     repo = "xbyak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a7N6pV0YKVT2O17Kfd7xZcT435zg+fp7CKT5AE8b4wA=";
+    hash = "sha256-59SKKSyOxvPYmR1rn7rxCwm9LAUlwRCi2FcrYQbhOmE=";
   };
 
   nativeBuildInputs = [ cmake ];
