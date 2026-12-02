From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.25.39 -> 0.25.72
Date: Wed, 02 Dec 2026 13:09:21 +0000
Message-ID: <596599.patch.00a618f62167@nixpkgs.nixlore.dev>
In-Reply-To: <596599@nixpkgs.nixlore.dev>
References: <596599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596599/commits/00a618f62167a1e5526a05d3d4d611983c1bf3c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff4f8b9a3b6feb8b2e1cac81a4c9764fc74fb601)
---
 pkgs/by-name/ja/jackett/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 822d3c031954..49c82d77036c 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.25.39";
+  version = "0.25.72";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PGUyxMjCsNqUWFd4ME/aUpLHWO9f8gd9QZhHSQDRFXk=";
+    hash = "sha256-Lx06HRbZqpGqM1F/8TyHKAb5RBkYZ3CNYrG+N0Y3cIE=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
