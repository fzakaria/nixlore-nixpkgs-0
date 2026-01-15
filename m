From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/99] fyne: 1.7.0 -> 1.7.1
Date: Thu, 15 Jan 2026 23:04:32 +0000
Message-ID: <480510.patch.a5f248cffeec@nixpkgs.nixlore.dev>
In-Reply-To: <480510@nixpkgs.nixlore.dev>
References: <480510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480510/commits/a5f248cffeec57bb114f735ce200434a30328dee
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fy/fyne/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 692af6ba883f..b5f79e98b6ac 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -16,17 +16,17 @@
 buildGoModule (finalAttrs: {
   pname = "fyne";
   # This is the current latest version
-  # version "1.26.1" was a typo of "1.7.0" - maybe, don't "upgrade" to it
-  version = "1.7.0";
+  # version "1.26.1" was a typo of "1.7.1" - maybe, don't "upgrade" to it
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "fyne-io";
     repo = "tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x2OfiFn5VHE3OrlfSMUQY1mckdnCcDpq1vqLmRi6yAg=";
+    hash = "sha256-NmO0AtD2lJMBOnlgFm6dXRp6NWMuyAIlckYLHugeJ1Q=";
   };
 
-  vendorHash = "sha256-J5JxKN0i5nbLTBgwZ5HJPFiqHd7yvP+YkyvPteD2xF0=";
+  vendorHash = "sha256-pTVl9NMqoLqRYrNFWSoagpELwbsW7t5kHYo+fEFQie0=";
 
   nativeBuildInputs = [ pkg-config ];
 
