From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rns-proxy: fix build on aarch64-darwin
Date: Sat, 17 Oct 2026 10:16:37 +0000
Message-ID: <575203.patch.255b5e6d659a@nixpkgs.nixlore.dev>
In-Reply-To: <575203@nixpkgs.nixlore.dev>
References: <575203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575203/commits/255b5e6d659aa6649827c0f78593b33e56f407fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-proxy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rn/rns-proxy/package.nix b/pkgs/by-name/rn/rns-proxy/package.nix
index 1f7b3327fe64..9890ad188160 100644
--- a/pkgs/by-name/rn/rns-proxy/package.nix
+++ b/pkgs/by-name/rn/rns-proxy/package.nix
@@ -12,6 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rns-proxy";
   version = "0.2.0";
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "mytecor";
