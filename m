From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval: drop obsolete `allowDeprecatedx86_64Darwin`
Date: Fri, 26 Jun 2026 06:55:05 +0000
Message-ID: <535510.patch.69dcfdbff4ca@nixpkgs.nixlore.dev>
In-Reply-To: <535510@nixpkgs.nixlore.dev>
References: <535510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535510/commits/69dcfdbff4ca2b90442e11b7063e22fee6081bbb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/outpaths.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index afbce48f3321..1c039d021c5f 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -35,9 +35,6 @@ let
             allowVariants = !attrNamesOnly;
             checkMeta = true;
 
-            # Silence the `x86_64-darwin` deprecation warning.
-            allowDeprecatedx86_64Darwin = true;
-
             handleEvalIssue =
               reason: errormsg:
               let
