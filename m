From: "maxence-lefebvre" <maxence.lfbvr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 2.4.6 -> 2.5.2
Date: Mon, 17 Aug 2026 10:47:02 +0000
Message-ID: <553614.patch.1d0bb91210e3@nixpkgs.nixlore.dev>
In-Reply-To: <553614@nixpkgs.nixlore.dev>
References: <553614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553614/commits/1d0bb91210e33b6b3a48b0add853e370702b5794
X-GitHub-Login: maxence-lefebvre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/moonrepo/moon/releases/tag/v2.5.2

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 4837c665d36a..6ad59470145b 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.4.6";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7gpFETidVK99Dtd22xCmKLdZHm6SBmxCuMqk6ganfe8=";
+    hash = "sha256-HR9C76TBmxLElZzNC/+Eyt61T2HYn6ElOGG50Oj3Eng=";
   };
 
-  cargoHash = "sha256-wcYk4Yz/PGhsiIHMNnyoHzBBhFHbrAmt+L9qX9HLb5Y=";
+  cargoHash = "sha256-6SgCcaPLQ6pj7bJU6iBV8mk8EsulCpFDL+26ip6TSgY=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
