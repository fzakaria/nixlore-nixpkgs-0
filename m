From: "Dan Habot" <dan.habot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ev/ev-cmd/package.nix
Date: Wed, 04 Feb 2026 04:38:06 +0000
Message-ID: <486822.patch.cce4789f2ee8@nixpkgs.nixlore.dev>
In-Reply-To: <486822@nixpkgs.nixlore.dev>
References: <486822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486822/commits/cce4789f2ee8b54b05f2daef235e32573430af4b
X-GitHub-Login: danhab99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/ev/ev-cmd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ev/ev-cmd/package.nix b/pkgs/by-name/ev/ev-cmd/package.nix
index 0a4b9e2f5dac..a417123c9713 100644
--- a/pkgs/by-name/ev/ev-cmd/package.nix
+++ b/pkgs/by-name/ev/ev-cmd/package.nix
@@ -9,6 +9,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ev-cmd";
   version = "1.0.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
