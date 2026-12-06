From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utf8cpp: 5.0.0 -> 5.0.1
Date: Sun, 06 Dec 2026 21:07:50 +0000
Message-ID: <598459.patch.90f305cd93d3@nixpkgs.nixlore.dev>
In-Reply-To: <598459@nixpkgs.nixlore.dev>
References: <598459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598459/commits/90f305cd93d32c993e5d4569c5ba8e8313c1f6cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index fff0fc87cde4..2d7977b11dd1 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "utf8cpp";
-  version = "5.0.0";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "nemtrif";
     repo = "utfcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vTO09rOJTL17glx+yhhnJwe5JGwV73SZtZdV+HQYNVQ=";
+    hash = "sha256-Ot19wW+8B3G5+2BmG3T6ET7uaCkV5+FFwatPt5gUXkE=";
   };
 
   nativeBuildInputs = [ cmake ];
