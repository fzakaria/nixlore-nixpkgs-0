From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technitium-dns-server-library: dns-server-v14.0.0 -> dns-server-v14.1.0
Date: Sat, 15 Nov 2025 15:18:14 +0000
Message-ID: <461950.patch.4ac38490009c@nixpkgs.nixlore.dev>
In-Reply-To: <461950@nixpkgs.nixlore.dev>
References: <461950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461950/commits/4ac38490009c95d873fd84ad4ccea200f88916aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/technitium-dns-server-library/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
index 5d826f5dfb69..5c8599c5152c 100644
--- a/pkgs/by-name/te/technitium-dns-server-library/package.nix
+++ b/pkgs/by-name/te/technitium-dns-server-library/package.nix
@@ -7,13 +7,13 @@
 }:
 buildDotnetModule rec {
   pname = "technitium-dns-server-library";
-  version = "dns-server-v14.0.0";
+  version = "dns-server-v14.1.0";
 
   src = fetchFromGitHub {
     owner = "TechnitiumSoftware";
     repo = "TechnitiumLibrary";
     tag = version;
-    hash = "sha256-vQAYNXSXWWuEMLj+zWQIM5A4BYcyiUlfp7+Ttk4R+MA=";
+    hash = "sha256-sjfxARatp7/9g8XWL1mLEFIWxLhpCtY2VEXgnukar4Q=";
     name = "${pname}-${version}";
   };
 
