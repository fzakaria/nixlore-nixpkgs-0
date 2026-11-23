From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] cxx-rs: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:24:57 +0000
Message-ID: <592270.patch.0651474b29a2@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/0651474b29a296ec77b18b4c4d43d51ae6fbc6ea
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cx/cxx-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cx/cxx-rs/package.nix b/pkgs/by-name/cx/cxx-rs/package.nix
index 2387f706e8e2..ea9b3bdbe9f9 100644
--- a/pkgs/by-name/cx/cxx-rs/package.nix
+++ b/pkgs/by-name/cx/cxx-rs/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cxx-rs";
   version = "1.0.194";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = "cxx";
