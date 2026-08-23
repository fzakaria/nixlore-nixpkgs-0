From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/vlm-screenshot-question: more precise instructions to fix test
Date: Sun, 23 Aug 2026 10:20:07 +0000
Message-ID: <555707.patch.ca6907148c10@nixpkgs.nixlore.dev>
In-Reply-To: <555707@nixpkgs.nixlore.dev>
References: <555707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555707/commits/ca6907148c1025caffb14d5c65769d81fc14f757
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vlm-screenshot-question.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vlm-screenshot-question.nix b/nixos/tests/vlm-screenshot-question.nix
index bc7363c92469..d0969192b528 100644
--- a/nixos/tests/vlm-screenshot-question.nix
+++ b/nixos/tests/vlm-screenshot-question.nix
@@ -54,7 +54,8 @@ let
             "Start your output with [output-start]."
             f" {question}"
             " Explain what you see, and your judgment."
-            " Then answer that question with exactly YES or NO, followed by [output-end]."
+            " On the final line, output exactly YES or NO."
+            " Then immediately output [output-end] with nothing else after it."
         )
 
         vlm_start = time.time()
