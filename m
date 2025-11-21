From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] or-tools: updated comments on patches
Date: Fri, 21 Nov 2025 18:31:10 +0000
Message-ID: <463827.patch.565f11e0dbf0@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/565f11e0dbf0b70e237bc8c0e0b00612e4eb0b0e
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index e84496913785..254ea0faadc4 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -64,9 +64,9 @@ let
   scipopt-scip' = scipopt-scip.overrideAttrs (old: {
     patches = old.patches or [ ] ++ [
       # from https://github.com/google/or-tools/commit/77a28070b9c4c83995ac6bbfa9544722ff3342ce#diff-c95174a817e73db366d414af1e329c1856f70e5158ed3994d43da88765ccc98f
-      ./scip.patch # https://github.com/google/or-tools/pull/4932/files#diff-e6b0a69b2e4b97ec922abc459d909483d440a1e0d2868bed263927b106b6efe6
+      # and updated with https://github.com/google/or-tools/pull/4932/files#diff-e6b0a69b2e4b97ec922abc459d909483d440a1e0d2868bed263927b106b6efe6
+      ./scip.patch
     ];
-    # message(STATUS "Finding Soplex")
     # Their patch forgets to find_package() soplex, bring it back.
     postPatch = (old.postPatch or "") + ''
       substituteInPlace CMakeLists.txt \
