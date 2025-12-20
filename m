From: "criyle" <git@goj.ac>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-judge: 1.10.0 -> 1.11.0
Date: Sat, 20 Dec 2025 20:12:17 +0000
Message-ID: <472803.patch.db8ff599d0ea@nixpkgs.nixlore.dev>
In-Reply-To: <472803@nixpkgs.nixlore.dev>
References: <472803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472803/commits/db8ff599d0ea9b851e9981578e35652a5fe18841
X-GitHub-Login: criyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-judge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
index d04b39234d36..73712f98f719 100644
--- a/pkgs/by-name/go/go-judge/package.nix
+++ b/pkgs/by-name/go/go-judge/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "go-judge";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "criyle";
     repo = "go-judge";
     rev = "v${version}";
-    hash = "sha256-Exc0wnpmpyqgSNfKgB37EJ8YWuNwq77M6tgMcNj6bCc=";
+    hash = "sha256-9D//GOcnME4VW4cYKhJnMNdZOoeXrzz7uEOn8ZfujPY=";
   };
 
-  vendorHash = "sha256-T1nquhsayyECOBmt9vWZb2EHswQvceAjg7pjMINOF68=";
+  vendorHash = "sha256-pz/S2YIlPeGEkx+epQlDnFAUQdKET7r5c//Cu70V0Bo=";
 
   tags = [
     "nomsgpack"
