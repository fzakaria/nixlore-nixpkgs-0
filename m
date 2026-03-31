From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix formatting: remove unnecessary parentheses
Date: Tue, 31 Mar 2026 10:09:53 +0000
Message-ID: <505254.patch.fa51321c61cc@nixpkgs.nixlore.dev>
In-Reply-To: <505254@nixpkgs.nixlore.dev>
References: <505254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505254/commits/fa51321c61cc0658ed85eae8720104f4dec851a2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index ab45b9daaddb..f0c5aa452262 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2949,7 +2949,7 @@ runTests {
 
   testRenderOptionValueMultilineStringWithQuotes = {
     # `''` would produce `'''` in `''...''` form
-    expr = lib.options.renderOptionValue ("line with '' quotes\nmore\n");
+    expr = lib.options.renderOptionValue "line with '' quotes\nmore\n";
     expected = {
       _type = "literalMD";
       text = "```nix\nline with '' quotes\nmore\n```";
