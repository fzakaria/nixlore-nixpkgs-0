From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/treefmt: check unsused definitions in lets
Date: Sat, 10 Jan 2026 20:14:38 +0000
Message-ID: <478796.patch.bca93ae30350@nixpkgs.nixlore.dev>
In-Reply-To: <478796@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796/commits/bca93ae30350ede0e8cf688a6342e14aa042a0e4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/treefmt.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index 57fa0703dec7..4f47cfe20d0f 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -128,7 +128,6 @@
           "--ignore=sema-unused-def-lambda-noarg-formal"
           "--ignore=sema-unused-def-lambda-witharg-arg"
           "--ignore=sema-unused-def-lambda-witharg-formal"
-          "--ignore=sema-unused-def-let"
           # TODO: remove after outstanding prelude diagnostics issues are fixed:
           # https://github.com/nix-community/nixd/issues/761
           # https://github.com/nix-community/nixd/issues/762
