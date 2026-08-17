From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docker-language-server: enable __structuredAttrs
Date: Mon, 17 Aug 2026 16:10:55 +0000
Message-ID: <553666.patch.101d59cc34da@nixpkgs.nixlore.dev>
In-Reply-To: <553666@nixpkgs.nixlore.dev>
References: <553666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553666/commits/101d59cc34da4fe6f9d24889857135edff7154da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
index 89f525736b63..14d45cfc1ccd 100644
--- a/pkgs/by-name/do/docker-language-server/package.nix
+++ b/pkgs/by-name/do/docker-language-server/package.nix
@@ -12,6 +12,7 @@
 buildGoModule (finalAttrs: {
   pname = "docker-language-server";
   version = "0.20.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
