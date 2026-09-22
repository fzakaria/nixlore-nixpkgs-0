From: "Mathew Manoj (root)" <64970593+mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.7.1 -> 0.7.2
Date: Tue, 22 Sep 2026 09:43:37 +0000
Message-ID: <565793.patch.b971890f26a1@nixpkgs.nixlore.dev>
In-Reply-To: <565793@nixpkgs.nixlore.dev>
References: <565793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565793/commits/b971890f26a12bf351ebd753bec52955dd773129
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index 73921d16ef44..cb342118d3af 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yxEC5PlTRg4U7M8I7/2jL48Qw/CX3F2phz6zxL6xfYU=";
+    hash = "sha256-er6TL3BvH8vN+IcaAwF8yc9lNbHxMNehQySIv6ECjzk=";
   };
 
   nativeBuildInputs = [
