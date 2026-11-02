From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gitlab-runner: 19.5.2 -> 19.5.3
Date: Mon, 02 Nov 2026 09:45:18 +0000
Message-ID: <582160.patch.2a9598b18348@nixpkgs.nixlore.dev>
In-Reply-To: <582160@nixpkgs.nixlore.dev>
References: <582160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582160/commits/2a9598b183489f33ead85cea2cbecad0a5712f5b
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gitlab-org/gitlab-runner/-/compare/v19.5.2...v19.5.3

Changelog: https://gitlab.com/gitlab-org/gitlab-runner/blob/v19.5.3/CHANGELOG.md
(cherry picked from commit e5a62d819d7d10419f042759f1885cc29268758a)
---
 pkgs/by-name/gi/gitlab-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index 57c219f21331..4ccc5692a3e2 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "19.5.2";
+  version = "19.5.3";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4iBgXjvt0ZfyJdElv/kcItcdij8SjDhWkOk+PSjxWko=";
+    hash = "sha256-O7HAmoF3b3RdWgfxN+R6zgyvyidTwqzpV7xZd+CIBpU=";
   };
 
   vendorHash = "sha256-Op1yK76t/v6zNn0D7hAf8QDdRPK0VcQP0Voy8Zt8J7c=";
