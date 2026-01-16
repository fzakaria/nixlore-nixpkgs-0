From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.3.37.1 -> 0.3.39.1
Date: Fri, 16 Jan 2026 07:00:05 +0000
Message-ID: <480616.patch.443c4c364651@nixpkgs.nixlore.dev>
In-Reply-To: <480616@nixpkgs.nixlore.dev>
References: <480616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480616/commits/443c4c364651436a591dc78b15a9f4a88b7e0390
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f49590f1240443b1e6b2bd9911196b30085fc8f8)
---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 847b9f720016..435c0cc4b349 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.3.37-1";
-  hash_aarch64-darwin = "sha256-RvktWUS12XF5dEn1Uq94vKcZSe89D+xXy6/0tfRVYVU=";
-  version_x86_64-linux = "0.3.37-1";
-  hash_x86_64-linux = "sha256-wNyTEHnxjlXtmLs9yc8p7KRAJX4i5aKSkgjGJuimSJQ=";
+  version_aarch64-darwin = "0.3.39-1";
+  hash_aarch64-darwin = "sha256-A3TfbFr4H7NNXo9e7Ro3MkdJ/svF6PyeQT34VnMAs2I=";
+  version_x86_64-linux = "0.3.39-1";
+  hash_x86_64-linux = "sha256-XIwJ0Dgc34yKMsx2/eBAbdDz9MyKOCx7YpFtYBFWu0U=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
