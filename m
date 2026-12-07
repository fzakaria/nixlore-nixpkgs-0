From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] vimPlugins.url-open: 1.7.1-unstable-2025-10-29 -> 2.9.0
Date: Mon, 07 Dec 2026 17:51:50 +0000
Message-ID: <598848.patch.197e2ccaefac@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/197e2ccaefaca31a6c6c0ee417798a2d3656de3e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sontungexpt/url-open/releases/tag/v2.9.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index bb4dce469486..5f22c0503aba 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19108,12 +19108,12 @@ final: prev: {
 
   url-open = buildVimPlugin {
     pname = "url-open";
-    version = "1.7.1-unstable-2025-10-29";
+    version = "2.9.0";
     src = fetchFromGitHub {
       owner = "sontungexpt";
       repo = "url-open";
-      rev = "dce2a9bc51e4885ea80ca03da5b4d0f719aaf820";
-      hash = "sha256-NWv2RJiy5JkKnqdGGXPoHvCkYaZSa6poPqhDjyowRQA=";
+      tag = "v2.9.0";
+      hash = "sha256-wX0onelA7MRfLa4NpZTyaEJOnLs/gS9xZqbNLvrgdz8=";
     };
     meta.homepage = "https://github.com/sontungexpt/url-open/";
     meta.license = getLicenseFromSpdxId "MIT";
