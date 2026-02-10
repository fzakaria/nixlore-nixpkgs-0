From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xygrib: switch from rev to hash
Date: Tue, 10 Feb 2026 23:11:49 +0000
Message-ID: <489241.patch.efaacd513cf2@nixpkgs.nixlore.dev>
In-Reply-To: <489241@nixpkgs.nixlore.dev>
References: <489241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489241/commits/efaacd513cf2d95e8c968bceeb4e4a29b59bfd99
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xy/xygrib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xy/xygrib/package.nix b/pkgs/by-name/xy/xygrib/package.nix
index ecac076e3eed..0d75836e8cb0 100644
--- a/pkgs/by-name/xy/xygrib/package.nix
+++ b/pkgs/by-name/xy/xygrib/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "opengribs";
     repo = "XyGrib";
     rev = "88c425ca2d7f4ba5d7ab75bfa25e177bee02d310";
-    sha256 = "sha256-qMMeRYIQqJpVRE3YjbXIiXHwS/CHs9l2QihszwQIr/A=";
+    hash = "sha256-qMMeRYIQqJpVRE3YjbXIiXHwS/CHs9l2QihszwQIr/A=";
   };
 
   nativeBuildInputs = [
