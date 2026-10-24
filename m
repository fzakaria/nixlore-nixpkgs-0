From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosh: add support for darwin
Date: Sat, 24 Oct 2026 15:47:37 +0000
Message-ID: <578357.patch.0e48ac5adb2d@nixpkgs.nixlore.dev>
In-Reply-To: <578357@nixpkgs.nixlore.dev>
References: <578357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578357/commits/0e48ac5adb2d8ac6de2457d13499721fa1f0c108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gosh/package.nix b/pkgs/by-name/go/gosh/package.nix
index 35c8773ff369..2a2f62bbf239 100644
--- a/pkgs/by-name/go/gosh/package.nix
+++ b/pkgs/by-name/go/gosh/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Reverse/bind shell generator";
     homepage = "https://github.com/redcode-labs/GoSH";
