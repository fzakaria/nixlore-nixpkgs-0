From: "Aadniz" <8147434+Aadniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-02-22 -> 0-unstable-2026-03-02
Date: Mon, 02 Mar 2026 14:07:43 +0000
Message-ID: <495845.patch.27a082254c56@nixpkgs.nixlore.dev>
In-Reply-To: <495845@nixpkgs.nixlore.dev>
References: <495845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495845/commits/27a082254c56af9296f2a04029303c149c2ae8b9
X-GitHub-Login: Aadniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update SearXNG to 2026-03-02, and add python requirement `cloudscraper` as seen in commit: https://github.com/searxng/searxng/commit/c3e3d2d85de1d82ecb6bbde469c1961306c268f7
---
 pkgs/by-name/se/searxng/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index cff29a46c7fb..87e14de305c0 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2026-02-22";
+    version = "0-unstable-2026-03-02";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "5054e69844cbedfa0f5184955d662d944bcd35c1";
-      hash = "sha256-JfkBDKggxJwdhLMaFBSlzYyE/6+U9j7i9e83jqGr5Tc=";
+      rev = "dd98f761ad393e9efce113bfe56cfd40aa10ed2a";
+      hash = "sha256-LSNStNZZddtWYbppPL4pNqT0oVcem/FLZFhk1DELG84=";
     };
 
     nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
@@ -53,6 +53,7 @@ python.pkgs.toPythonModule (
       [
         babel
         certifi
+        cloudscraper
         fasttext-predict
         flask
         flask-babel
