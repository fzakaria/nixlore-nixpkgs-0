From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] github-runner: drop schmittlauch as maintainer
Date: Thu, 03 Sep 2026 09:48:29 +0000
Message-ID: <559473.patch.61cf5e26963a@nixpkgs.nixlore.dev>
In-Reply-To: <559473@nixpkgs.nixlore.dev>
References: <559473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559473/commits/61cf5e26963ac80a96bf327bcaf9701c9a7bc4db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 594b869331162dd7e065088aa30c3071a08b4c74)
---
 pkgs/by-name/gi/github-runner/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 5249b9eeb9c6..570d43f8aede 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -377,7 +377,6 @@ buildDotnetModule (finalAttrs: {
       kfollesdal
       aanderse
       zimbatm
-      schmittlauch
       osnyx
     ];
     platforms = [
