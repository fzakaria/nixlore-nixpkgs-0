From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightspark: 0.9.0 -> 0.10.0
Date: Sun, 18 Oct 2026 13:58:19 +0000
Message-ID: <575616.patch.e28292e00f70@nixpkgs.nixlore.dev>
In-Reply-To: <575616@nixpkgs.nixlore.dev>
References: <575616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575616/commits/e28292e00f7065095a8ca852d75c41f30442dedf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightspark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightspark/package.nix b/pkgs/by-name/li/lightspark/package.nix
index 302141088b66..6e325515356c 100644
--- a/pkgs/by-name/li/lightspark/package.nix
+++ b/pkgs/by-name/li/lightspark/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightspark";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "lightspark";
     repo = "lightspark";
     tag = finalAttrs.version;
-    hash = "sha256-2+Kmwj2keCMR7UbKbY6UvrkX4CnW61elres8ltiZuUg=";
+    hash = "sha256-ZY/zrhEf+t5fOp9zXoDryIdTxHxFU53chjNuVrfEvM4=";
   };
 
   postPatch = ''
