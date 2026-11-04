From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elephant: enable structuredAttrs
Date: Wed, 04 Nov 2026 17:24:35 +0000
Message-ID: <583249.patch.063123d288fe@nixpkgs.nixlore.dev>
In-Reply-To: <583249@nixpkgs.nixlore.dev>
References: <583249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583249/commits/063123d288fe50cdc1ea617d68087d6ed001a737
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elephant/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/elephant/package.nix b/pkgs/by-name/el/elephant/package.nix
index 509e274d3c83..0241f49a6029 100644
--- a/pkgs/by-name/el/elephant/package.nix
+++ b/pkgs/by-name/el/elephant/package.nix
@@ -33,6 +33,8 @@ buildGoModule (finalAttrs: {
   pname = "elephant";
   version = "2.22.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "elephant";
