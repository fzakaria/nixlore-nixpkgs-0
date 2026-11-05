From: "Ran" <153046887+RanEigen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Replace buildGo127Module with buildGoModule
Date: Thu, 05 Nov 2026 17:15:15 +0000
Message-ID: <583690.patch.bfc6e12aeea2@nixpkgs.nixlore.dev>
In-Reply-To: <583690@nixpkgs.nixlore.dev>
References: <583690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583690/commits/bfc6e12aeea22b64799f4d67dc480cf881382eb6
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 809c3def90ae..b954efdd92db 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitea,
-  buildGo127Module,
+  buildGoModule,
   testers,
   gitea-actions-runner,
   nixosTests,
