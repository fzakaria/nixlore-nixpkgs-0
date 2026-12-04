From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfido2: enable structuredAttrs
Date: Fri, 04 Dec 2026 14:30:08 +0000
Message-ID: <597514.patch.e8aae7e00121@nixpkgs.nixlore.dev>
In-Reply-To: <597514@nixpkgs.nixlore.dev>
References: <597514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597514/commits/e8aae7e00121b978ec7dc7f6a90e785bd2d0f563
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfido2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index 0ae4fba24380..08ffa116e68e 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -73,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
   # causes possible redefinition of _FORTIFY_SOURCE?
   hardeningDisable = [ "fortify3" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = ''
       Provides library functionality for FIDO 2.0, including communication with a device over USB.
