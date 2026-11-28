From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherpa-onnx: modernize
Date: Sat, 28 Nov 2026 23:03:47 +0000
Message-ID: <594772.patch.aa0b31751e49@nixpkgs.nixlore.dev>
In-Reply-To: <594772@nixpkgs.nixlore.dev>
References: <594772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594772/commits/aa0b31751e49a110d1d550ad3b4ce259d4ecae20
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sh/sherpa-onnx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
index dca64efa899a..fd1b563ec81b 100644
--- a/pkgs/by-name/sh/sherpa-onnx/package.nix
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -132,6 +132,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sherpa-onnx";
   version = "1.13.8";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "k2-fsa";
     repo = "sherpa-onnx";
