From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotrace: 0.31.10 -> 0.31.11
Date: Sat, 14 Nov 2026 01:06:05 +0000
Message-ID: <587919.patch.42b8569e45d1@nixpkgs.nixlore.dev>
In-Reply-To: <587919@nixpkgs.nixlore.dev>
References: <587919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587919/commits/42b8569e45d1379d76aec52ae816e5af1f7b59eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotrace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autotrace/package.nix b/pkgs/by-name/au/autotrace/package.nix
index 0517ccac08e3..29d5c9c33ebf 100644
--- a/pkgs/by-name/au/autotrace/package.nix
+++ b/pkgs/by-name/au/autotrace/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "autotrace";
-  version = "0.31.10";
+  version = "0.31.11";
 
   src = fetchFromGitHub {
     owner = "autotrace";
     repo = "autotrace";
     tag = version;
-    hash = "sha256-PbEK5+7jcYIwYmgxBIOpNyj2KJNPfqKBKb+wYwoLKSo=";
+    hash = "sha256-M4a+/RbuAfH7i7Dbo8YA0I34VhChSu6UbM3a0aUj5qw=";
   };
 
   nativeBuildInputs = [
