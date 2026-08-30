From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] gradle: set to gradle_9
Date: Sun, 30 Aug 2026 20:45:39 +0000
Message-ID: <558158.patch.5f53704df81c@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/5f53704df81c4ece80cb25eb382b855d79511e8f
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md                     | 3 +--
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..8701e1e43106 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -23,8 +23,7 @@
 
 ### Breaking changes {#sec-nixpkgs-release-27.05-lib-breaking}
 
-- Create the first release note entry in this section!
-
+- `gradle` has been upgraded to Gradle 9, which has breaking changes. See [upstream's migration guide](https://docs.gradle.org/current/userguide/upgrading_major_version_9.html) for details.
 
 ### Deprecations {#sec-nixpkgs-release-27.05-lib-deprecations}
 
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 1dcf565f5c22..c3199d305ca1 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -412,5 +412,5 @@ rec {
   };
 
   # Default version of Gradle in nixpkgs.
-  gradle = gradle_8;
+  gradle = gradle_9;
 }
