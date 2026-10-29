From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] artalk: enable structuredAttrs
Date: Thu, 29 Oct 2026 23:59:23 +0000
Message-ID: <580732.patch.91e55614ad3e@nixpkgs.nixlore.dev>
In-Reply-To: <580732@nixpkgs.nixlore.dev>
References: <580732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580732/commits/91e55614ad3e603e888e7e125f7324e458f961e2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 869b5af999be..0b8fb704910f 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -15,6 +15,8 @@ buildGoModule (finalAttrs: {
   pname = "artalk";
   version = "2.10.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
