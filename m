From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-cpp: set pname, version
Date: Thu, 05 Feb 2026 16:51:28 +0000
Message-ID: <487344.patch.997556c11ac6@nixpkgs.nixlore.dev>
In-Reply-To: <487344@nixpkgs.nixlore.dev>
References: <487344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487344/commits/997556c11ac6908ac5c3376251dc55738b7f371b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/he/hello-cpp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
index e8391645f934..0d17f17ad7e5 100644
--- a/pkgs/by-name/he/hello-cpp/package.nix
+++ b/pkgs/by-name/he/hello-cpp/package.nix
@@ -6,7 +6,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "hello-cpp";
+  pname = "hello-cpp";
+  version = lib.trivial.version;
   src = ./src;
   nativeBuildInputs = [
     cmake
