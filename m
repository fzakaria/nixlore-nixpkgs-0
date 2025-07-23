From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wofi: separate dev output
Date: Wed, 23 Jul 2025 22:57:02 +0000
Message-ID: <427896.patch.a16526c762b3@nixpkgs.nixlore.dev>
In-Reply-To: <427896@nixpkgs.nixlore.dev>
References: <427896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427896/commits/a16526c762b3482a1b6bea4109b1038451b2ccd5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wofi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wo/wofi/package.nix b/pkgs/by-name/wo/wofi/package.nix
index 587ac8d03732..b7bf125930d3 100644
--- a/pkgs/by-name/wo/wofi/package.nix
+++ b/pkgs/by-name/wo/wofi/package.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
   pname = "wofi";
   version = "1.4.1";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromSourcehut {
     repo = "wofi";
     owner = "~scoopta";
