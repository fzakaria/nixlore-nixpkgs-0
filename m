From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metadata: 0.1.10 -> 0.1.12
Date: Thu, 20 Nov 2025 18:00:34 +0000
Message-ID: <463530.patch.3b9da4ad52a6@nixpkgs.nixlore.dev>
In-Reply-To: <463530@nixpkgs.nixlore.dev>
References: <463530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463530/commits/3b9da4ad52a697f375e8ba708bf9c765e21782aa
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zmwangx/metadata/compare/v0.1.10...v0.1.12

Updated ffmpeg-next dependency in v0.1.11:
https://github.com/zmwangx/metadata/commit/1bf3a96e6054d4c6375ebab99f7c555a66f0e309
---
 pkgs/by-name/me/metadata/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
index eb7163eafaa4..d967994cc6a1 100644
--- a/pkgs/by-name/me/metadata/package.nix
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "metadata";
-  version = "0.1.10";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "zmwangx";
     repo = "metadata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wZ1wLygPFBFZsSYJGxNzYV+mXtbN68GY3nMYDFHPZHo=";
+    hash = "sha256-gDOYqPwrWUfUTCx+p+ZpwsP8XxUufDCGem/WzW5cQPc=";
   };
 
-  cargoHash = "sha256-pWekXsjAhK4wyjf95nZO+Wj9PcH87D8vYsRFAE/w/sw=";
+  cargoHash = "sha256-tUVaseaavm746sxaA2A3ua4ZxzoKSnRQ4rJRBeO9t1U=";
 
   nativeBuildInputs = [
     pkg-config
