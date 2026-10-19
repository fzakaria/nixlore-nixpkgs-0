From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karabiner-dk: 6.6.0 -> 8.6.0
Date: Mon, 19 Oct 2026 13:12:26 +0000
Message-ID: <575998.patch.bf8e5e99908f@nixpkgs.nixlore.dev>
In-Reply-To: <575998@nixpkgs.nixlore.dev>
References: <575998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575998/commits/bf8e5e99908fbb348153619c4a5c18faa057863e
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ka/karabiner-dk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karabiner-dk/package.nix b/pkgs/by-name/ka/karabiner-dk/package.nix
index 19bbbb9497f6..cf4cc20f4af3 100644
--- a/pkgs/by-name/ka/karabiner-dk/package.nix
+++ b/pkgs/by-name/ka/karabiner-dk/package.nix
@@ -12,14 +12,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "karabiner-dk";
-  sourceVersion = "6.6.0";
+  sourceVersion = "8.6.0";
   version = lib.defaultTo finalAttrs.sourceVersion driver-version;
 
   src = fetchFromGitHub {
     owner = "pqrs-org";
     repo = "Karabiner-DriverKit-VirtualHIDDevice";
     tag = "v${finalAttrs.sourceVersion}";
-    hash = "sha256-e4hdP70tb3qyrcplZbDjMlPj4OnX6EdBBJWAgjZCtuM=";
+    hash = "sha256-o0b1dKdrBLk0+UOQfOHBhd+Wsdl/kQTXoyHCFecu86c=";
   };
 
   nativeBuildInputs = [
