From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] github-runner: add myself as maintainer
Date: Mon, 31 Aug 2026 20:54:24 +0000
Message-ID: <558544.patch.6562a6d6fe21@nixpkgs.nixlore.dev>
In-Reply-To: <558544@nixpkgs.nixlore.dev>
References: <558544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558544/commits/6562a6d6fe21801e78d06e57d8f1caaae9bcd32a
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 050a3dd62b2f..93354fe9a90f 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -370,6 +370,7 @@ buildDotnetModule (finalAttrs: {
       aanderse
       zimbatm
       schmittlauch
+      osnyx
     ];
     platforms = [
       "x86_64-linux"
