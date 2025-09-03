From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libax25: enable strictDeps
Date: Wed, 03 Sep 2025 15:12:27 +0000
Message-ID: <439888.patch.ff3cd2bce1ab@nixpkgs.nixlore.dev>
In-Reply-To: <439888@nixpkgs.nixlore.dev>
References: <439888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439888/commits/ff3cd2bce1ab1645f34e8ea3995f6d2e040a3e95
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libax25/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libax25/package.nix b/pkgs/by-name/li/libax25/package.nix
index 1b639ebb5c48..34c114aa6d04 100644
--- a/pkgs/by-name/li/libax25/package.nix
+++ b/pkgs/by-name/li/libax25/package.nix
@@ -10,6 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libax25";
   version = "0.0.12-rc5";
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     glibc
