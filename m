From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlabform: 6.3.2 -> 6.3.3
Date: Fri, 20 Nov 2026 19:11:12 +0000
Message-ID: <590964.patch.f7e42ce9a6fe@nixpkgs.nixlore.dev>
In-Reply-To: <590964@nixpkgs.nixlore.dev>
References: <590964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590964/commits/f7e42ce9a6fef24205901cf87008df4ccee98f60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 3045d5abeff3..0bdbb3203ff3 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
-  version = "6.3.2";
+  version = "6.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitlabform";
     repo = "gitlabform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0zerTSgJZNESO6SbiryRJz0TyPd5XbE2yTL7BPtxG2k=";
+    hash = "sha256-AJSaS8YjXJvU0OmkhGJg0gqBHdovthSmDTtrLmjq5og=";
   };
 
   postPatch = ''
