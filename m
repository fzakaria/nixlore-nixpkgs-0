From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbt: 3.11 -> 3.12
Date: Mon, 06 Jul 2026 09:48:54 +0000
Message-ID: <538926.patch.50a9793ef6a5@nixpkgs.nixlore.dev>
In-Reply-To: <538926@nixpkgs.nixlore.dev>
References: <538926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538926/commits/50a9793ef6a5467efbbc6e2f1074148961c9a4d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbt/package.nix b/pkgs/by-name/mb/mbt/package.nix
index 9d27befd7e69..608bad06e32b 100644
--- a/pkgs/by-name/mb/mbt/package.nix
+++ b/pkgs/by-name/mb/mbt/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mbt";
-  version = "3.11";
+  version = "3.12";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "mbt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7PpUa/WoPMjdADi1ongQkvqSDWPeb1dNsWee2hjGArk=";
+    hash = "sha256-GBjLkQV+y3x+b+Jw0/Ni3q6zM03Ilk4IgGMteKq+cM0=";
   };
 
   nativeBuildInputs = [
