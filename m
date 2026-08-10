From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] expand-response-params: enable structuredAttrs
Date: Mon, 10 Aug 2026 12:11:25 +0000
Message-ID: <551108.patch.6b6dc37b89b2@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/6b6dc37b89b2e0e5d1f3ee3f29280a2505a2d3b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expand-response-params/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ex/expand-response-params/package.nix b/pkgs/by-name/ex/expand-response-params/package.nix
index 83972f6ed97a..6e13e3046d61 100644
--- a/pkgs/by-name/ex/expand-response-params/package.nix
+++ b/pkgs/by-name/ex/expand-response-params/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation {
     mv expand-response-params${stdenv.hostPlatform.extensions.executable} $prefix/bin/
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Internal tool used by the nixpkgs wrapper scripts for processing response files";
     longDescription = ''
