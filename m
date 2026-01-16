From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dotnet/wrapper: inherit meta.broken
Date: Fri, 16 Jan 2026 14:18:30 +0000
Message-ID: <480711.patch.39f7908692de@nixpkgs.nixlore.dev>
In-Reply-To: <480711@nixpkgs.nixlore.dev>
References: <480711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480711/commits/39f7908692de2f6ebf9226d48450f8c78a193500
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 537368d3cb78bcaab8bf2134c570014fb09e51be)
---
 pkgs/development/compilers/dotnet/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index e4cf6e158f71..1e66c4dbd0de 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -33,6 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       license
       maintainers
       platforms
+      broken
       ;
   };
 
