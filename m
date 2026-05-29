From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] unittestCheckHook: comment noting the discover subcommand position
Date: Fri, 29 May 2026 05:29:04 +0000
Message-ID: <525430.patch.a90804c84acb@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/a90804c84acb31334c63c6b67b2839cb2b5354e5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/python/hooks/unittest-check-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index c0d01f4d955f..426932ba8b14 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -10,6 +10,7 @@ unittestCheckPhase() {
   local -a flagsArray=()
 
   if [[ -z "${dontUseUnittestDiscover-}" ]]; then
+    # The `discover` sub-command must precede any other command-line argument.
     flagsArray+=("discover")
   fi
 
