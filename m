From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: 19.5.2 -> 19.5.3
Date: Mon, 09 Nov 2026 08:05:16 +0000
Message-ID: <585309.patch.e5a62d819d7d@nixpkgs.nixlore.dev>
In-Reply-To: <585309@nixpkgs.nixlore.dev>
References: <585309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585309/commits/e5a62d819d7d10419f042759f1885cc29268758a
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gitlab-org/gitlab-runner/-/compare/v19.5.2...v19.5.3

Changelog: https://gitlab.com/gitlab-org/gitlab-runner/blob/v19.5.3/CHANGELOG.md
---
 pkgs/by-name/gi/gitlab-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index c50d9a885163..851356362bcd 100644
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
