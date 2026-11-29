From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.11.11 -> 26.11.17
Date: Sun, 29 Nov 2026 23:06:52 +0000
Message-ID: <595271.patch.6515cadfd831@nixpkgs.nixlore.dev>
In-Reply-To: <595271@nixpkgs.nixlore.dev>
References: <595271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595271/commits/6515cadfd831358a1094403df86702942213499d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 003e91064734..9277b9a6c275 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.11.11";
+  version = "26.11.17";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-e9awWWy5hMsSvNVjTXKQzblFe6lPQoF9hQzCEr3wsWg=";
+    hash = "sha256-p75C0jHsdxADZWKnae0zdqXdDnLrE/LXXCkKxPK44JQ=";
   };
 
   nativeBuildInputs = [
