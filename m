From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smoked-salmon: 0.10.1 -> 0.19.0
Date: Mon, 19 Oct 2026 08:50:26 +0000
Message-ID: <575886.patch.b11007b79e20@nixpkgs.nixlore.dev>
In-Reply-To: <575886@nixpkgs.nixlore.dev>
References: <575886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575886/commits/b11007b79e201102986c3f1cba8708f4242672f2
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index e888f449472c..8cef67c73653 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -19,14 +19,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smoked-salmon";
-  version = "0.10.1";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smokin-salmon";
     repo = "smoked-salmon";
     tag = finalAttrs.version;
-    hash = "sha256-kgBTdQTWzGmKWsHjtazaVvQoTulyF5WNFPEUuoanCo4=";
+    hash = "sha256-qm+AJXHWXuz89dhMtpt24BdnlFfajMQBIXZvyFif2Vs=";
   };
 
   # Upstream tends to use very narrow version constraints
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     [
       aiohttp
       aiohttp-jinja2
+      aiohttp-socks
       aiolimiter
       anyio
       asyncclick
@@ -56,11 +57,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       musicbrainzngs
       mutagen
       numpy
+      openai
       pillow
       platformdirs
       pycambia
       pyimgbox
-      pyoxipng
       pyperclip
       qbittorrent-api
       requests
@@ -71,7 +72,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       transmission-rpc
       unidecode
     ]
-    ++ aiohttp.optional-dependencies.speedups
     ++ beautifulsoup4.optional-dependencies.lxml
     ++ msgspec.optional-dependencies.toml;
 
