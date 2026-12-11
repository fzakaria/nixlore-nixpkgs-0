From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypnotix: 5.10 -> 5.12
Date: Fri, 11 Dec 2026 02:38:14 +0000
Message-ID: <600595.patch.f47c870e4c55@nixpkgs.nixlore.dev>
In-Reply-To: <600595@nixpkgs.nixlore.dev>
References: <600595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600595/commits/f47c870e4c557e0085eeb7b83acc702c737c3e03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypnotix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypnotix/package.nix b/pkgs/by-name/hy/hypnotix/package.nix
index b8ed47582a83..0d0d3367e93f 100644
--- a/pkgs/by-name/hy/hypnotix/package.nix
+++ b/pkgs/by-name/hy/hypnotix/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypnotix";
-  version = "5.10";
+  version = "5.12";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "hypnotix";
     tag = finalAttrs.version;
-    hash = "sha256-okKHE5xUSjSbeZw1AjWKGoC8DhZ5xI6V8tVqmjXNkQY=";
+    hash = "sha256-uGJcK2kTe85o08QW9YsDHE/3BFP2hf86h4FRULar6Nc=";
   };
 
   patches = [
