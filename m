From: "Qubic" <77882752+AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sigrok-cli: 0.7.2-unstable-2023-04-10 -> 0.8.0-unstable-2024-08-26
Date: Fri, 23 Jan 2026 20:20:33 +0000
Message-ID: <483165.patch.512badeac7bc@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165/commits/512badeac7bc7d3173045591e1fe4813f5fe7ea9
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigrok-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sigrok-cli/package.nix b/pkgs/by-name/si/sigrok-cli/package.nix
index 102f6a985396..288cd335f9a9 100644
--- a/pkgs/by-name/si/sigrok-cli/package.nix
+++ b/pkgs/by-name/si/sigrok-cli/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation {
   pname = "sigrok-cli";
-  version = "0.7.2-unstable-2023-04-10";
+  version = "0.8.0-unstable-2024-08-26";
 
   src = fetchgit {
     url = "git://sigrok.org/sigrok-cli";
-    rev = "9d9f7b82008e3b3665bda12a63a3339e9f7aabc3";
-    hash = "sha256-B2FJxRkfKELrtqxZDv5QTvntpu9zJnTK15CAUYbf+5M=";
+    rev = "f44dd91347e7ac797cefc23162b9fcf0b7329f1f";
+    hash = "sha256-LJ+32XiQYfjMLYze/zICVKvqmhtyc85zvxAXXi2HIi0=";
   };
 
   nativeBuildInputs = [
