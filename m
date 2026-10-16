From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.2.23 -> 3.3.1
Date: Fri, 16 Oct 2026 09:33:47 +0000
Message-ID: <574779.patch.c1872496dc91@nixpkgs.nixlore.dev>
In-Reply-To: <574779@nixpkgs.nixlore.dev>
References: <574779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574779/commits/c1872496dc91027c495b6d3aa4045ae567af6d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index fafbeef11643..624982d0429d 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.2.23";
+  version = "3.3.1";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-qZx5TX+3yi42WbnSIwwHrv97LnkJKI3rry1J2838wxo=";
+    hash = "sha256-iPq85OBUrS7CciQZzJjN7Urge2AIt3NYtWwTwTjYbAk=";
   };
 
   nativeBuildInputs = [
