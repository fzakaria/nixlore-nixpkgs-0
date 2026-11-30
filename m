From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] utf8cpp: enable strictDeps
Date: Mon, 30 Nov 2026 07:34:17 +0000
Message-ID: <595443.patch.4483ca343bdd@nixpkgs.nixlore.dev>
In-Reply-To: <595443@nixpkgs.nixlore.dev>
References: <595443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595443/commits/4483ca343bdd3dc151a404200dd699b2e8a297d3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index fff0fc87cde4..0a1d6a726e5d 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   doCheck = true;
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://github.com/nemtrif/utfcpp";
     changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${finalAttrs.version}";
