From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cannelloni: 2.0.1 -> 2.1.2
Date: Thu, 20 Aug 2026 12:05:39 +0000
Message-ID: <554675.patch.6f336db47673@nixpkgs.nixlore.dev>
In-Reply-To: <554675@nixpkgs.nixlore.dev>
References: <554675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554675/commits/6f336db47673ee882a9604b6937ef50ca854e459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cannelloni/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cannelloni/package.nix b/pkgs/by-name/ca/cannelloni/package.nix
index beb9eca9c14d..4e10b10515dd 100644
--- a/pkgs/by-name/ca/cannelloni/package.nix
+++ b/pkgs/by-name/ca/cannelloni/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cannelloni";
-  version = "2.0.1";
+  version = "2.1.2";
   src = fetchFromGitHub {
     owner = "mguentner";
     repo = "cannelloni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lHZmsgtIL7edODXV8lWfVwMhnS40n9wD8iVyAzJycbA=";
+    hash = "sha256-TONHXDT0DTDPYREI0bMrumNI0wFB7FMt10UyoQYZ+es=";
   };
 
   nativeBuildInputs = [
