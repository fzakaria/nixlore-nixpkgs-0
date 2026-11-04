From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envsubst: enable structuredAttrs
Date: Wed, 04 Nov 2026 19:23:44 +0000
Message-ID: <583295.patch.9f9817414058@nixpkgs.nixlore.dev>
In-Reply-To: <583295@nixpkgs.nixlore.dev>
References: <583295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583295/commits/9f9817414058d844d444786712841a0f976fd4e8
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envsubst/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/en/envsubst/package.nix b/pkgs/by-name/en/envsubst/package.nix
index a150fe502990..f6dfb247dada 100644
--- a/pkgs/by-name/en/envsubst/package.nix
+++ b/pkgs/by-name/en/envsubst/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "envsubst";
   version = "1.4.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "a8m";
     repo = "envsubst";
