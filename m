From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.smolagents: fix duckduckgo-search renamed ddgs
Date: Wed, 27 Aug 2025 19:08:50 +0000
Message-ID: <437624.patch.e3647452600b@nixpkgs.nixlore.dev>
In-Reply-To: <437624@nixpkgs.nixlore.dev>
References: <437624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437624/commits/e3647452600bdd4f577cb9d8681eb879f4cb5615
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smolagents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index e33ac26a8b55..977710b04449 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -33,7 +33,7 @@
   # openai
   openai,
   # toolkit
-  duckduckgo-search,
+  ddgs,
   markdownify,
   # torch
   numpy,
@@ -108,7 +108,7 @@ buildPythonPackage rec {
     #   opentelemetry-sdk
     # ];
     toolkit = [
-      duckduckgo-search
+      ddgs
       markdownify
     ];
     torch = [
