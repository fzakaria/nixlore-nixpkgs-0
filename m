From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] github-runner: drop schmittlauch as maintainer
Date: Mon, 31 Aug 2026 20:54:25 +0000
Message-ID: <558544.patch.594b86933116@nixpkgs.nixlore.dev>
In-Reply-To: <558544@nixpkgs.nixlore.dev>
References: <558544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558544/commits/594b869331162dd7e065088aa30c3071a08b4c74
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 93354fe9a90f..b5782385b344 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -369,7 +369,6 @@ buildDotnetModule (finalAttrs: {
       kfollesdal
       aanderse
       zimbatm
-      schmittlauch
       osnyx
     ];
     platforms = [
