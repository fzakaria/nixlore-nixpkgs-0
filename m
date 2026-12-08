From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hyprtoolkit: 0.7.0 -> 0.8.0
Date: Tue, 08 Dec 2026 02:08:52 +0000
Message-ID: <599049.patch.0aae8aa78a6f@nixpkgs.nixlore.dev>
In-Reply-To: <599049@nixpkgs.nixlore.dev>
References: <599049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599049/commits/0aae8aa78a6f6a5870ec91ee7d16534f4c4e11df
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
index 618e3f53adde..5564e51e88a2 100644
--- a/pkgs/by-name/hy/hyprtoolkit/package.nix
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -20,13 +20,13 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprtoolkit";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprtoolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8gcXtO1YwjFBT0c0dBPlcd5+JugonvKPruKnUzP4zHQ=";
+    hash = "sha256-lz0FiUWYaguQrIT2R3MKNiT5uQ+l8eclz9SRDWFMp9k=";
   };
 
   nativeBuildInputs = [
