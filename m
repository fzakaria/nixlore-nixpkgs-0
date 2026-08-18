From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurea: 1.6.1 -> 1.7.0
Date: Tue, 18 Aug 2026 16:11:55 +0000
Message-ID: <553981.patch.4dcdf6b47900@nixpkgs.nixlore.dev>
In-Reply-To: <553981@nixpkgs.nixlore.dev>
References: <553981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553981/commits/4dcdf6b4790050fe869051b937e14d0755a1a03b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/aurea/package.nix b/pkgs/by-name/au/aurea/package.nix
index 0bad074fe21a..4d804aecde98 100644
--- a/pkgs/by-name/au/aurea/package.nix
+++ b/pkgs/by-name/au/aurea/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "aurea";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = false; # uses meson
 
   src = fetchFromGitHub {
     owner = "CleoMenezesJr";
     repo = "Aurea";
     tag = finalAttrs.version;
-    hash = "sha256-XoLqtuh4ZIeKo8xb1ccaK+9K3uGuQfZt9Fb6NeUDCjE=";
+    hash = "sha256-q+96G+bT3m3fOKHhOXTHFJ3ZlGXvrp89ga9Hg0c7Lcc=";
   };
 
   nativeBuildInputs = [
