From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-helpers: enable structuredAttrs
Date: Fri, 30 Oct 2026 00:11:54 +0000
Message-ID: <580739.patch.9b7ba1267414@nixpkgs.nixlore.dev>
In-Reply-To: <580739@nixpkgs.nixlore.dev>
References: <580739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580739/commits/9b7ba126741478b4bae2029f5db2575b38bc3192
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-credential-helpers/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/docker-credential-helpers/package.nix b/pkgs/by-name/do/docker-credential-helpers/package.nix
index c05d739f3f9f..6b7da1b66779 100644
--- a/pkgs/by-name/do/docker-credential-helpers/package.nix
+++ b/pkgs/by-name/do/docker-credential-helpers/package.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
   pname = "docker-credential-helpers";
   version = "0.9.12";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "docker";
     repo = "docker-credential-helpers";
