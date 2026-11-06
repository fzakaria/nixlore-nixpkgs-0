From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] publicsuffix-list: 0-unstable-2026-09-02 -> 0-unstable-2026-10-22
Date: Fri, 06 Nov 2026 13:40:51 +0000
Message-ID: <584015.patch.16e96878389d@nixpkgs.nixlore.dev>
In-Reply-To: <584015@nixpkgs.nixlore.dev>
References: <584015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584015/commits/16e96878389d244c0827a188b927a7139e2acdfd
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed424d8a01127e8aa2e6752c1d2e23ac00167be3)
---
 pkgs/by-name/pu/publicsuffix-list/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/publicsuffix-list/package.nix b/pkgs/by-name/pu/publicsuffix-list/package.nix
index 321e48eabc22..c0b8a4cbbefa 100644
--- a/pkgs/by-name/pu/publicsuffix-list/package.nix
+++ b/pkgs/by-name/pu/publicsuffix-list/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "publicsuffix-list";
-  version = "0-unstable-2026-09-02";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "publicsuffix";
     repo = "list";
-    rev = "0f1fa47ec45056a19c2fdcd32a08442de9715d12";
-    hash = "sha256-MkO+Lm7iF7woUPRXZ0bg7CUxtSEw+RwtQEt+00ZY61w=";
+    rev = "8437e5262f13305f94087abe699b4fe2be1d1de8";
+    hash = "sha256-b8r5D3whhAF+TjFLw22J6TqgSHaSjfWOBgg+PB5vdAk=";
   };
 
   dontBuild = true;
