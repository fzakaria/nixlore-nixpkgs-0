From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.3.18.3 -> 0.3.20.3
Date: Wed, 23 Jul 2025 05:07:38 +0000
Message-ID: <427643.patch.5943e3474751@nixpkgs.nixlore.dev>
In-Reply-To: <427643@nixpkgs.nixlore.dev>
References: <427643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427643/commits/5943e34747512d32bfad2f60823c8aa863fd4572
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 5b09ad492418..6735fc6af7b5 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,10 +7,10 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-darwin = "0.3.18-3";
-  hash_aarch64-darwin = "sha256-U720DYnywuqzZuYewzDSIqKoA5+AV7IsupmQwxOG84k=";
-  version_x86_64-linux = "0.3.18-3";
-  hash_x86_64-linux = "sha256-KnOu1fUcx1HIaijnq5K5jfALWXuU4PISPT2bF4xP9NA=";
+  version_aarch64-darwin = "0.3.20-3";
+  hash_aarch64-darwin = "sha256-dMf31mtKRDUbuYXE6cH9beG9s6mQI2eZIa7FYNhVvUU=";
+  version_x86_64-linux = "0.3.20-3";
+  hash_x86_64-linux = "sha256-JxWfqulAQX5b60cavo5KwdGoBF0KPz9L3wKPuF+weY4=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
