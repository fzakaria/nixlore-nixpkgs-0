From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: 0-unstable-2025-07-15 -> 0-unstable-2025-09-17
Date: Fri, 19 Sep 2025 16:54:49 +0000
Message-ID: <444396.patch.9498d55a7c84@nixpkgs.nixlore.dev>
In-Reply-To: <444396@nixpkgs.nixlore.dev>
References: <444396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444396/commits/9498d55a7c84b043de6348950fb5eedda8fbc3a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openasar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index fb9a69acdb16..fe71005c1b3b 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openasar";
-  version = "0-unstable-2025-07-15";
+  version = "0-unstable-2025-09-17";
 
   src = fetchFromGitHub {
     owner = "GooseMod";
     repo = "OpenAsar";
-    rev = "92abbb0e3efc39e553fd24e9125c42cdba1318ec";
-    hash = "sha256-9PTseQdQ6YbeuBbcBnPr+OXP5wNYDJgv8s9sn8hGSgk=";
+    rev = "bf8a71e2fcf1c77761092b7b899839164e3a596c";
+    hash = "sha256-gKaqLIlEJUUTbXBQ0E97bHS6Z1HFdmEt8jsvkQH4hI8=";
   };
 
   postPatch = ''
