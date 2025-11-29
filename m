From: "Wojciech Nawrocki" <wjnawrocki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] par2cmdline: 0.8.1 -> 1.0.0
Date: Sat, 29 Nov 2025 22:25:04 +0000
Message-ID: <466405.patch.3292b9abae64@nixpkgs.nixlore.dev>
In-Reply-To: <466405@nixpkgs.nixlore.dev>
References: <466405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466405/commits/3292b9abae6438a85c9ba4f51316ce0e85ad895f
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index 6f69f0e48eed..170173107e79 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "par2cmdline";
-  version = "0.8.1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "Parchive";
     repo = "par2cmdline";
     rev = "v${version}";
-    sha256 = "11mx8q29cr0sryd11awab7y4mhqgbamb1ss77rffjj6in8pb4hdk";
+    hash = "sha256-io9Ofep3t2EJrHBX9gft+JJflYRp0bRX+zFnOFIAsTw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
