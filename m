From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/by-name/gr/gridix: enable structured attrs
Date: Wed, 15 Apr 2026 02:09:51 +0000
Message-ID: <510152.patch.ae4495ffda33@nixpkgs.nixlore.dev>
In-Reply-To: <510152@nixpkgs.nixlore.dev>
References: <510152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510152/commits/ae4495ffda33a417796b2d1fd93da5dbec315757
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 0a5755e5b21a..947639a03bb6 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -10,6 +10,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "gridix";
   version = "5.0.0";
 
