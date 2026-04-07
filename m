From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amass: 5.0.1 -> 5.1.1
Date: Tue, 07 Apr 2026 06:29:34 +0000
Message-ID: <507497.patch.d0bf37f854fc@nixpkgs.nixlore.dev>
In-Reply-To: <507497@nixpkgs.nixlore.dev>
References: <507497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507497/commits/d0bf37f854fc191142f92d006e81651cc485eb53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amass/package.nix b/pkgs/by-name/am/amass/package.nix
index 321cce14983e..00893b5cb316 100644
--- a/pkgs/by-name/am/amass/package.nix
+++ b/pkgs/by-name/am/amass/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "amass";
-  version = "5.0.1";
+  version = "5.1.1";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libpostalWithData ];
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "OWASP";
     repo = "Amass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uAuBWzEwppnmYacfPI7MZUW+7PdSs3EqYm1WQI4fthQ=";
+    hash = "sha256-d4zy64W5cIseOVAaekN5Q4I5WuLz+M/cP7FXQ3CQ+mk=";
   };
 
-  vendorHash = "sha256-/AowoZfOk2tib996oC2hsMnzbe/CVbCBesTWXp6xE6Y=";
+  vendorHash = "sha256-3MpE61ixMps4IRIZkqjzG225zk4fsERkssoNoItUXbQ=";
 
   # https://github.com/OWASP/Amass/issues/640
   doCheck = false;
