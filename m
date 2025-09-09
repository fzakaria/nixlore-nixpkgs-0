From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/README.md: adjust wording
Date: Tue, 09 Sep 2025 08:07:04 +0000
Message-ID: <441405.patch.8bb3b72d5387@nixpkgs.nixlore.dev>
In-Reply-To: <441405@nixpkgs.nixlore.dev>
References: <441405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441405/commits/8bb3b72d538728af7f30e63bf34bca7e5fe04de0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 807ce4b7b340eb5bdb9439e1183172a80a208ad1)
---
 ci/eval/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/README.md b/ci/eval/README.md
index 2e7ae0d3876b..d29ff94eb4a3 100644
--- a/ci/eval/README.md
+++ b/ci/eval/README.md
@@ -8,7 +8,7 @@ Furthermore it also allows local evaluation using:
 nix-build ci -A eval.baseline
 ```
 
-The most important two arguments are:
+The two most important arguments are:
 - `--arg evalSystems`: The set of systems for which `nixpkgs` should be evaluated.
   Defaults to the four official platforms (`x86_64-linux`, `aarch64-linux`, `x86_64-darwin` and `aarch64-darwin`).
   Example: `--arg evalSystems '["x86_64-linux" "aarch64-darwin"]'`
