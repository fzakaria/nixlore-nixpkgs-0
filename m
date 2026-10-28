From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: 3.3.1 -> 3.3.6
Date: Wed, 28 Oct 2026 11:27:29 +0000
Message-ID: <580011.patch.f7228553879f@nixpkgs.nixlore.dev>
In-Reply-To: <580011@nixpkgs.nixlore.dev>
References: <580011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580011/commits/f7228553879f674b91608d4ec9cf67f37e74a162
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 624982d0429d..6440f6212888 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reqable";
-  version = "3.3.1";
+  version = "3.3.6";
 
   src = fetchurl {
     url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
-    hash = "sha256-iPq85OBUrS7CciQZzJjN7Urge2AIt3NYtWwTwTjYbAk=";
+    hash = "sha256-NAP1WYtZcvrt8bqKES9/gbyE7BiJ3cmTaSyiFpPiOro=";
   };
 
   nativeBuildInputs = [
