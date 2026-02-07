From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages: set pname
Date: Sat, 07 Feb 2026 00:19:57 +0000
Message-ID: <487803.patch.01e5f6a38744@nixpkgs.nixlore.dev>
In-Reply-To: <487803@nixpkgs.nixlore.dev>
References: <487803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487803/commits/01e5f6a38744cc85d2a57667adb10d47e852b895
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 10ea06c415bd..d74f28e132f4 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -130,6 +130,7 @@ lib.makeOverridable (
 
       #name = builtins.trace (attrs.name or "no attr.name" ) "${namePrefix}${gemName}-${version}";
       name = attrs.name or "${namePrefix}${gemName}-${suffix}";
+      pname = gemName;
 
       inherit src;
 
