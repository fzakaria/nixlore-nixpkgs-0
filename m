From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc_cli: 1.85.1 -> 1.85.2
Date: Thu, 12 Nov 2026 11:14:42 +0000
Message-ID: <587137.patch.2676e8b2ab68@nixpkgs.nixlore.dev>
In-Reply-To: <587137@nixpkgs.nixlore.dev>
References: <587137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587137/commits/2676e8b2ab68398bc444032766a0e0abac7c213b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc_cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc_cli/package.nix b/pkgs/by-name/gr/grpc_cli/package.nix
index 608a386dba00..b0932d94f0f5 100644
--- a/pkgs/by-name/gr/grpc_cli/package.nix
+++ b/pkgs/by-name/gr/grpc_cli/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc_cli";
-  version = "1.85.1";
+  version = "1.85.2";
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V9X8gjgNkSKFRMybaQTqz4fPWYnvfukqY/Tj1FPZuiw=";
+    hash = "sha256-+/MeLfX8OKnh+qG+zI98aC8M59icyZ9uMDvQkyvrBBw=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
