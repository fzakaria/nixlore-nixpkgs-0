From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grpc: enable structuredAttrs
Date: Mon, 26 Oct 2026 13:41:02 +0000
Message-ID: <579220.patch.77ffea1f058c@nixpkgs.nixlore.dev>
In-Reply-To: <579220@nixpkgs.nixlore.dev>
References: <579220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579220/commits/77ffea1f058c353e39a8e4e6ddd8f7e79baed826
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 248b77f85c87..43659bc3ef36 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -133,6 +133,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit arrow-cpp;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C based gRPC (C++, Python, Ruby, Objective-C, PHP, C#)";
     license = lib.licenses.asl20;
