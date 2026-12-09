From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-validate: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:18:44 +0000
Message-ID: <599937.patch.1a12f4391313@nixpkgs.nixlore.dev>
In-Reply-To: <599937@nixpkgs.nixlore.dev>
References: <599937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599937/commits/1a12f43913137bfeb0358eacd3ea774ad26fe6e2
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-validate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/protoc-gen-validate/package.nix b/pkgs/by-name/pr/protoc-gen-validate/package.nix
index 49b74e45ccde..b27336f9690f 100644
--- a/pkgs/by-name/pr/protoc-gen-validate/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-validate/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   excludedPackages = [ "tests" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Protobuf plugin for generating polyglot message validators";
     homepage = "https://github.com/envoyproxy/protoc-gen-validate";
