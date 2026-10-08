From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] autopush-rs: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:30 +0000
Message-ID: <571869.patch.f6ddb03c271e@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/f6ddb03c271efec597efe3fe5265b2240b6bc609
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopush-rs/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index 56f1a5cf2e9f..f0f4a5d7e6c9 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -24,8 +24,6 @@ let
       pname = "fernet_key";
       inherit version src;
 
-      __structuredAttrs = true;
-
       format = "other";
 
       # this would run the upstream docker makefile
