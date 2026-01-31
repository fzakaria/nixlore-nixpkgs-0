From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnss-mysql: 1.7.1 -> 1.7.2
Date: Sat, 31 Jan 2026 19:52:04 +0000
Message-ID: <485713.patch.a912ad16c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <485713@nixpkgs.nixlore.dev>
References: <485713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485713/commits/a912ad16c1e1db7caef7854afa6b9947bbd855a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnss-mysql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnss-mysql/package.nix b/pkgs/by-name/li/libnss-mysql/package.nix
index 125c6a8c0f39..33256cad349c 100644
--- a/pkgs/by-name/li/libnss-mysql/package.nix
+++ b/pkgs/by-name/li/libnss-mysql/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnss-mysql";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "saknopper";
     repo = "libnss-mysql";
     rev = "v${finalAttrs.version}";
-    sha256 = "1fhsswa3h2nkhjkyjxxqnj07rlx6bmfvd8j521snimx2jba8h0d6";
+    sha256 = "sha256-/oeUe94NfOzKrHhiIEW0cMXP5pAqPHulRO82JwPrv5I=";
   };
 
   nativeBuildInputs = [
