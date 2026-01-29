From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfsw: 20240303 -> 20260105
Date: Thu, 29 Jan 2026 12:37:05 +0000
Message-ID: <485035.patch.0ca83edb6d93@nixpkgs.nixlore.dev>
In-Reply-To: <485035@nixpkgs.nixlore.dev>
References: <485035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485035/commits/0ca83edb6d9336d331ccfaffeb9c51ca481bc938
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfsw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jfsw/package.nix b/pkgs/by-name/jf/jfsw/package.nix
index 97e51f48ebbe..ce928fb45b0c 100644
--- a/pkgs/by-name/jf/jfsw/package.nix
+++ b/pkgs/by-name/jf/jfsw/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jfsw";
-  version = "20240303";
+  version = "20260105";
 
   src = fetchFromGitHub {
     owner = "jonof";
     repo = "jfsw";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-bOUgRa9zWufTFEj5huXAKeRerV8PqfqQVDoVUvRrj2I=";
+    hash = "sha256-L/EtdbyU6uZbSajQkI8IclskIfzm15uikSK2EZZZHXA=";
   };
 
   nativeBuildInputs = [
