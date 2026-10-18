From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinstpatch: 1.1.7 -> 1.1.8
Date: Sun, 18 Oct 2026 07:52:47 +0000
Message-ID: <575519.patch.8bed4f090c89@nixpkgs.nixlore.dev>
In-Reply-To: <575519@nixpkgs.nixlore.dev>
References: <575519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575519/commits/8bed4f090c8935ab4c954d0c0f8c2640042c83e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libinstpatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinstpatch/package.nix b/pkgs/by-name/li/libinstpatch/package.nix
index 47366123c669..61b5c3afc0a4 100644
--- a/pkgs/by-name/li/libinstpatch/package.nix
+++ b/pkgs/by-name/li/libinstpatch/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinstpatch";
-  version = "1.1.7";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "swami";
     repo = "libinstpatch";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-y3rmCQk3homgnWT/i/qhKJ6gRO8opMFnaC0T8d5UN48=";
+    sha256 = "sha256-4SQi1quUoPnj477HBsfqNt3cbQw0eGVfQTHYSqXEmUU=";
   };
 
   nativeBuildInputs = [
