From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-oauth: 0.17.2 -> 0.18.0
Date: Fri, 23 Oct 2026 01:42:32 +0000
Message-ID: <577616.patch.a1cf2ca94652@nixpkgs.nixlore.dev>
In-Reply-To: <577616@nixpkgs.nixlore.dev>
References: <577616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577616/commits/a1cf2ca9465263f397f820099c3d54a6846cd029
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-oauth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-oauth/package.nix b/pkgs/by-name/gi/git-credential-oauth/package.nix
index 7e34fbf3c810..ebe2e241e3c2 100644
--- a/pkgs/by-name/gi/git-credential-oauth/package.nix
+++ b/pkgs/by-name/gi/git-credential-oauth/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-oauth";
-  version = "0.17.2";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "hickford";
     repo = "git-credential-oauth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-M4SsqF5RE2OZv7Ehf5o79lyeNmNlkiYDPyz2G6HYC88=";
+    hash = "sha256-A9LXnjBp8no9zk59wQpEH6LJS7aKUXNCl9jceI3xsNU=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
