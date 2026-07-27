From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli: 2.13.0 -> 2.14.2
Date: Mon, 27 Jul 2026 01:54:43 +0000
Message-ID: <546137.patch.138bfe31a0f2@nixpkgs.nixlore.dev>
In-Reply-To: <546137@nixpkgs.nixlore.dev>
References: <546137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546137/commits/138bfe31a0f29ce986438c1493765e8649b361c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
index b2a468be6fea..595f20804e86 100644
--- a/pkgs/by-name/ki/kiro-cli/package.nix
+++ b/pkgs/by-name/ki/kiro-cli/package.nix
@@ -21,21 +21,21 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli";
-  version = "2.13.0";
+  version = "2.14.2";
 
   src =
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-8qEnlNv8lQK3SCjYJ/AdfWB/RELpjLI0VQ7n4vKA7DI=";
+        hash = "sha256-Q9y4sv7CrcAJUyWJPy8gXh6gfpIm7d9rr6odqlI7Y00=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-uKR5ZxuijDgfIJ4DmDVhN5XGHDyOyiRkLcTie2iuzZU=";
+        hash = "sha256-ikhU5yoY2UGmW6kfAJmaDljtxKeyGFa6jQxHIGg/m04=";
       };
       aarch64-darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
-        hash = "sha256-GAK8+adzrEc1kXtHVCNC1aU09C86D9mroSQv7dXvbfo=";
+        hash = "sha256-EU2GDOiK5iRN6Cxrf9e79BGoVmVIkYTZyfx8uaOoqBs=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
