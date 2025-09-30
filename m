From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh: make AGPL dependency configurable
Date: Tue, 30 Sep 2025 06:59:10 +0000
Message-ID: <447395.patch.0cc9205dd3f2@nixpkgs.nixlore.dev>
In-Reply-To: <447395@nixpkgs.nixlore.dev>
References: <447395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447395/commits/0cc9205dd3f2cb0e65345e1da371d54b0636484e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 807ac6d176b2..e9ae74f0c637 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -14,6 +14,7 @@
   buildPackages,
   nixosTests,
 
+  # Yodl provides the conversion to troff man pages and to TeXinfo
   enableYodl ? true,
   yodl,
 }:
