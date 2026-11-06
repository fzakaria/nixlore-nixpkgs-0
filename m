From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: 0.8.1 -> 0.8.3
Date: Fri, 06 Nov 2026 16:00:18 +0000
Message-ID: <584072.patch.cab173c5ffb0@nixpkgs.nixlore.dev>
In-Reply-To: <584072@nixpkgs.nixlore.dev>
References: <584072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584072/commits/cab173c5ffb04ede58d591a10b52eecbc7c5a83c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-graph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 303753718735..424e5874cc60 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
-  version = "0.8.1";
+  version = "0.8.3";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "git-bahn";
     repo = "git-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NtgD2NxV1JREzBKCcytawuhKvgQz+vP2ginduzEr3jw=";
+    hash = "sha256-tBv47iXYQicwAuAeKshuW2qDwJrz9NBm0KVqrQc8mVg=";
   };
 
-  cargoHash = "sha256-ZQ3zJYtTCOLpFV/rQ08NtTfwUNQ0MEAOdK7j9c3uMgM=";
+  cargoHash = "sha256-+MAQ3TyfLrpbrgPIDT5KWrbwsfL49QnvIiVA0nsRMNU=";
 
   env.LIBGIT2_NO_VENDOR = 1;
 
