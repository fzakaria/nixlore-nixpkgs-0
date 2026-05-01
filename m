From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: use nodejs 22
Date: Fri, 01 May 2026 09:10:36 +0000
Message-ID: <515348.patch.a9a11d2959a8@nixpkgs.nixlore.dev>
In-Reply-To: <515348@nixpkgs.nixlore.dev>
References: <515348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515348/commits/a9a11d2959a86584af8fe30f8a4fb1d77d24e3bd
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NodeJS 20 is EOL and they use 22 themself: https://gitlab.com/gitlab-org/gitlab/-/blob/v18.11.2-ee/.tool-versions?ref_type=tags
---
 pkgs/by-name/gi/gitlab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 175f71710a05..8f7efd2ab854 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   net-tools,
   nixosTests,
-  nodejs_20,
+  nodejs_22,
   replace,
   ruby_3_3,
   stdenv,
@@ -266,7 +266,7 @@ let
     nativeBuildInputs = [
       rubyEnv.wrappedRuby
       rubyEnv.bundler
-      nodejs_20
+      nodejs_22
       git
       cacert
       yarnConfigHook
