From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: 0.30.0 -> 0.39.0
Date: Wed, 28 Oct 2026 20:00:51 +0000
Message-ID: <580214.patch.8a48fd66386e@nixpkgs.nixlore.dev>
In-Reply-To: <580214@nixpkgs.nixlore.dev>
References: <580214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580214/commits/8a48fd66386ec2fe4a61128440c7c40337f0a1ab
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/matthart1983/netwatch/compare/v0.30.0...v0.39.0
superseeds: #572316
---
 pkgs/by-name/ne/netwatch/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
index bd927445c3b7..21803958d12d 100644
--- a/pkgs/by-name/ne/netwatch/package.nix
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -10,17 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netwatch-tui";
-  version = "0.30.0";
+  version = "0.39.0";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "netwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pzkg7ME7qtAddeV9OIPwrbPqvQPOad11ryMui5Ma1xU=";
+    hash = "sha256-ToLWFEf6eD3JU5GBUyLcSZmVNokky0sxeOHAgH1x85I=";
   };
 
-  cargoHash = "sha256-Kj4sE9zuZIhorNwQcqmAcLGZuonzq8cfYyo91HWD/Tw=";
+  cargoHash = "sha256-iqaLDCnar/bSg4BXyftTx9kHKr4hn5SlPSED28KrpQ0=";
 
   nativeBuildInputs = [ pkg-config ];
 
