From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spruce: 1.35.24 -> 1.35.26
Date: Sat, 14 Nov 2026 14:56:02 +0000
Message-ID: <588216.patch.301718a128d8@nixpkgs.nixlore.dev>
In-Reply-To: <588216@nixpkgs.nixlore.dev>
References: <588216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588216/commits/301718a128d82a85252fcd3e20817e6e4d0913db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spruce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index e60c18d5a869..7b53543f76c6 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "spruce";
-  version = "1.35.24";
+  version = "1.35.26";
 
   src = fetchFromGitHub {
     owner = "geofffranks";
     repo = "spruce";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-41tw7QmCDyfn5joKb4t8N/61Xum6f59fSfyiymLVkiM=";
+    hash = "sha256-WI+acTARd8CUEG+Kt3RYEujkDFAS4Qe2AMtnbbtmw8I=";
   };
 
   vendorHash = null;
