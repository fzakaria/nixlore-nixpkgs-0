From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] simit: enable structured attributes
Date: Fri, 22 May 2026 08:56:36 +0000
Message-ID: <522962.patch.82595ae42248@nixpkgs.nixlore.dev>
In-Reply-To: <522962@nixpkgs.nixlore.dev>
References: <522962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522962/commits/82595ae42248cb5ca46cecb5fbe4bb01228cf2ff
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/si/simit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simit/package.nix b/pkgs/by-name/si/simit/package.nix
index 1dc4510abf6f..54f8cce8e2b4 100644
--- a/pkgs/by-name/si/simit/package.nix
+++ b/pkgs/by-name/si/simit/package.nix
@@ -12,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "simit";
   version = "0.8.0";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     pname = "simit";
     inherit (finalAttrs) version;
