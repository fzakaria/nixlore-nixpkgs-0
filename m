From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.6.2 -> 2.6.3
Date: Tue, 24 Nov 2026 03:12:20 +0000
Message-ID: <592401.patch.f31295000a97@nixpkgs.nixlore.dev>
In-Reply-To: <592401@nixpkgs.nixlore.dev>
References: <592401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592401/commits/f31295000a974fccd46f09230d287efafbe53c8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/ausweisapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 16f83bb571b7..d88bed3434b0 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.6.2";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp";
     rev = finalAttrs.version;
-    hash = "sha256-arJECA7SjVfXQLptpZOjLPeMR5t9/3jWByLMgAUUpu8=";
+    hash = "sha256-yNFQHI/Xua/KaJTxXQWTS4LaW4iA0LnIoCK+eyEWuuk=";
   };
 
   postPatch = ''
