From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] github-runner: add myself as maintainer
Date: Thu, 03 Sep 2026 09:48:28 +0000
Message-ID: <559473.patch.99854627535f@nixpkgs.nixlore.dev>
In-Reply-To: <559473@nixpkgs.nixlore.dev>
References: <559473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559473/commits/99854627535fb05bcb4b8c25070989396bb832fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6562a6d6fe21801e78d06e57d8f1caaae9bcd32a)
---
 pkgs/by-name/gi/github-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 75676751815e..5249b9eeb9c6 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -378,6 +378,7 @@ buildDotnetModule (finalAttrs: {
       aanderse
       zimbatm
       schmittlauch
+      osnyx
     ];
     platforms = [
       "x86_64-linux"
