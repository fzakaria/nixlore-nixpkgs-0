From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nbxplorer: 2.6.17 -> 2.6.23
Date: Sat, 21 Nov 2026 13:46:50 +0000
Message-ID: <591317.patch.8d8414e4f616@nixpkgs.nixlore.dev>
In-Reply-To: <591317@nixpkgs.nixlore.dev>
References: <591317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591317/commits/8d8414e4f616e45c6a56e422959d1c662981fd76
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nb/nbxplorer/deps.json   | 21 +++++++++++++--------
 pkgs/by-name/nb/nbxplorer/package.nix |  4 ++--
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nb/nbxplorer/deps.json b/pkgs/by-name/nb/nbxplorer/deps.json
index 1a56e0eb6061..a33459a77726 100644
--- a/pkgs/by-name/nb/nbxplorer/deps.json
+++ b/pkgs/by-name/nb/nbxplorer/deps.json
@@ -6,13 +6,13 @@
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.11",
-    "hash": "sha256-/5hoxKRU7e60Zeu6MzAjRk9VChL7I6CzFDz9I9aHGM0="
+    "version": "10.0.14",
+    "hash": "sha256-zLk3g2vrYm9xgbV7R0uUOJsnZJ5Y9EMtlOOWek0rPLM="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.11",
-    "hash": "sha256-xaVQXc2DlrhHoachCyxz9e1JoHYV2gkoV/jwHLQLPgg="
+    "version": "10.0.14",
+    "hash": "sha256-9hnstCqkUQiUnbxPlPfZoZ8Re4bOtvfVYDPkbnJnYZ4="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -21,13 +21,18 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.12",
-    "hash": "sha256-kxDd2BE1a6YI+I51JPFmBuIjkAHYl0mzGDpsHAKpDdg="
+    "version": "10.0.17",
+    "hash": "sha256-aUmn6R+diAhVFAA/cmuBIxI++tYPrsX7q4lEei6ikoI="
+  },
+  {
+    "pname": "NBitcoin",
+    "version": "10.0.20",
+    "hash": "sha256-uB0R7Tl7AZXp11lMrehACFnux3OBcF6GjnnHevv+4es="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.8",
-    "hash": "sha256-5rjdpwZ0m3RbxuABfCtEKh3LUy8eQvkUHKVThojj9Zw="
+    "version": "6.0.12",
+    "hash": "sha256-QlOlmm95sYqR9BICScU2RTS9lhQywrSou8laXOmV0RU="
   },
   {
     "pname": "NETStandard.Library.Ref",
diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index 3cdbed39c418..98e424d4b126 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "nbxplorer";
-  version = "2.6.17";
+  version = "2.6.23";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "NBXplorer";
     tag = "v${version}";
-    hash = "sha256-HdTNHtmFsjhqfzYxBqob31NHJ10sdIqc6Iaqxe59IJI=";
+    hash = "sha256-Zgv3ZIrUF1AzINbMzBk5yIAOU6noTWOD/VUolnQsoMA=";
   };
 
   projectFile = "NBXplorer/NBXplorer.csproj";
