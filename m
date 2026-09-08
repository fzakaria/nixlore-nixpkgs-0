From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imnodes: fix version; enable strictDeps, structuredAttrs
Date: Tue, 08 Sep 2026 00:55:53 +0000
Message-ID: <561110.patch.99b9b0fb574d@nixpkgs.nixlore.dev>
In-Reply-To: <561110@nixpkgs.nixlore.dev>
References: <561110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561110/commits/99b9b0fb574db72783f7165fc63468da93ebd779
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imnodes/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imnodes/package.nix b/pkgs/by-name/im/imnodes/package.nix
index f00f17e82fc4..9d806d67eed2 100644
--- a/pkgs/by-name/im/imnodes/package.nix
+++ b/pkgs/by-name/im/imnodes/package.nix
@@ -13,12 +13,15 @@
 
 stdenv.mkDerivation {
   pname = "imnodes";
-  version = "unstable-2025-06-25";
+  version = "0.5-unstable-2025-06-25";
   outputs = [
     "out"
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Nelarius";
     repo = "imnodes";
