From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zentra: init at 0.15.3
Date: Sat, 19 Sep 2026 21:18:51 +0000
Message-ID: <565050.patch.7d956e417235@nixpkgs.nixlore.dev>
In-Reply-To: <565050@nixpkgs.nixlore.dev>
References: <565050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565050/commits/7d956e4172357f7af5c0cb8ed80f93cc19503e1c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI agent harness tool designed to assist with SAST and DAST

https://github.com/johannus22/zentra
---
 pkgs/by-name/ze/zentra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zentra/package.nix b/pkgs/by-name/ze/zentra/package.nix
index 20be5754bf95..7ac68065a633 100644
--- a/pkgs/by-name/ze/zentra/package.nix
+++ b/pkgs/by-name/ze/zentra/package.nix
@@ -55,6 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "CLI agent harness tool designed to assist with SAST and DAST";
     homepage = "https://github.com/johannus22/zentra";
