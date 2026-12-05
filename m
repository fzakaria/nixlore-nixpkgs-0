From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcue-lang: enable structuredAttrs
Date: Sat, 05 Dec 2026 17:21:07 +0000
Message-ID: <598033.patch.7195cc43254d@nixpkgs.nixlore.dev>
In-Reply-To: <598033@nixpkgs.nixlore.dev>
References: <598033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598033/commits/7195cc43254df39faab652e813a0582cc821e178
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcue-lang/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcue-lang/package.nix b/pkgs/by-name/li/libcue-lang/package.nix
index d045fab657d1..f77d608cd3ca 100644
--- a/pkgs/by-name/li/libcue-lang/package.nix
+++ b/pkgs/by-name/li/libcue-lang/package.nix
@@ -52,6 +52,8 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Use CUE from C and C-like languages";
     homepage = "https://cuelang.org/";
