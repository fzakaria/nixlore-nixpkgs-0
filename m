From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openrct2: add `__structuredAttrs` and `strictDeps` attributes
Date: Wed, 03 Jun 2026 01:16:14 +0000
Message-ID: <527361.patch.9a57e7f8313c@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361/commits/9a57e7f8313cf9c91f39c26a568bb150fcd33801
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 96713155bebd..b0d3f000e098 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openrct2";
   version = "0.5.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OpenRCT2";
     repo = "OpenRCT2";
