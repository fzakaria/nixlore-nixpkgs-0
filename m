From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numbat: 1.16.0 -> 1.17.0
Date: Sun, 28 Dec 2025 10:47:19 +0000
Message-ID: <474771.patch.78111aef93df@nixpkgs.nixlore.dev>
In-Reply-To: <474771@nixpkgs.nixlore.dev>
References: <474771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474771/commits/78111aef93df737c553002d5f625f0ee5193bfe1
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numbat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
index 74568d49b6ad..7b23f05e1b32 100644
--- a/pkgs/by-name/nu/numbat/package.nix
+++ b/pkgs/by-name/nu/numbat/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "numbat";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "numbat";
     tag = "v${version}";
-    hash = "sha256-1CAUl9NB1QjduXgwOIcMclXA6SpaTP+kd3j25BK5Q/8=";
+    hash = "sha256-mqZv6D+YbMWyGL12mVN3AaL9o6jW2pu41HM1qRgAPtc=";
   };
 
-  cargoHash = "sha256-EBfhi7puB2To/1GLbXW6Tz1zazDswvh+NqqBkeqRtAI=";
+  cargoHash = "sha256-X0vlC5vVCdfNMmP2NOhzSN493Vbvvpt6B8y7DDXfVzk=";
 
   env.NUMBAT_SYSTEM_MODULE_PATH = "${placeholder "out"}/share/numbat/modules";
 
