From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: fix version scheme
Date: Sat, 25 Jul 2026 23:54:03 +0000
Message-ID: <545794.patch.09a4fcc4da7f@nixpkgs.nixlore.dev>
In-Reply-To: <545794@nixpkgs.nixlore.dev>
References: <545794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545794/commits/09a4fcc4da7fde453fab2cdf7d5b876ff4253b58
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
index c8697d6bf930..20b56495e345 100644
--- a/pkgs/by-name/rc/rc/package.nix
+++ b/pkgs/by-name/rc/rc/package.nix
@@ -33,7 +33,7 @@ assert (lineEditingLibrary == "readline") -> readlineSupport;
 assert (lineEditingLibrary == "editline") -> editlineSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "rc";
-  version = "unstable-2025-10-01";
+  version = "1.7.4-unstable-2025-10-01";
 
   src = fetchFromGitHub {
     owner = "rakitzis";
