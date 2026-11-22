From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intellij-idea-oss: mention why it's not getting updates
Date: Sun, 22 Nov 2026 13:43:20 +0000
Message-ID: <591733.patch.8b31de2927b0@nixpkgs.nixlore.dev>
In-Reply-To: <591733@nixpkgs.nixlore.dev>
References: <591733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591733/commits/8b31de2927b00f1feeff9b58d11183eb840c97a8
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To save the next person the time of trying to fix issues in the old
build system only to find out it's no longer supported anyway :D
---
 pkgs/by-name/in/intellij-idea-oss/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
index c86b1c9f6b9a..d309c6ca44d8 100644
--- a/pkgs/by-name/in/intellij-idea-oss/package.nix
+++ b/pkgs/by-name/in/intellij-idea-oss/package.nix
@@ -58,7 +58,8 @@ jetbrains.mkJetBrainsProduct {
     knownVulnerabilities = [
       ''
         This version of IDEA has multiple known security vulnerabilities, see NIXPKGS-2026-2269: https://tracker.security.nixos.org/issues/NIXPKGS-2026-2269.
-        The package `jetbrains.idea-oss` is currently not receiving updates in nixpkgs, consider using `jetbrains.idea`.
+        The package `jetbrains.idea-oss` is currently not receiving updates in nixpkgs
+        due to the upstream build system switching to bazel, consider using `jetbrains.idea`.
       ''
     ];
   };
