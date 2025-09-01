From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ci/eval/README.md: adjust wording
Date: Mon, 01 Sep 2025 19:44:29 +0000
Message-ID: <439306.patch.807ce4b7b340@nixpkgs.nixlore.dev>
In-Reply-To: <439306@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306/commits/807ce4b7b340eb5bdb9439e1183172a80a208ad1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/README.md b/ci/eval/README.md
index 57cde7c65fe9..9e89ed900a14 100644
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
