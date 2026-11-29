From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] templ: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:11:41 +0000
Message-ID: <595280.patch.6847b97579ec@nixpkgs.nixlore.dev>
In-Reply-To: <595280@nixpkgs.nixlore.dev>
References: <595280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595280/commits/6847b97579ecef008cff1b664e69f9f222b9f1e3
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/templ/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/templ/package.nix b/pkgs/by-name/te/templ/package.nix
index a2e05e076031..0017f87aa8e2 100644
--- a/pkgs/by-name/te/templ/package.nix
+++ b/pkgs/by-name/te/templ/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "templ";
   version = "0.3.1118";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "a-h";
     repo = "templ";
