From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kafkactl: 5.21.0 -> 5.22.0
Date: Wed, 02 Dec 2026 16:00:19 +0000
Message-ID: <596686.patch.664ac735360e@nixpkgs.nixlore.dev>
In-Reply-To: <596686@nixpkgs.nixlore.dev>
References: <596686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596686/commits/664ac735360ea96d5f6a806fbec4af5a36f4c908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafkactl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index 8fa4fb8fcbf9..316580dcfcff 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kafkactl";
-  version = "5.21.0";
+  version = "5.22.0";
 
   src = fetchFromGitHub {
     owner = "deviceinsight";
     repo = "kafkactl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fx2LartpXQbfAvXbfJRBDbdGKTjAX/c9cJruS3/Qms0=";
+    hash = "sha256-M0BvrJFfQjbDlvjzDF+yZDBpX1OIHfxODL8JhUPYXKk=";
   };
 
-  vendorHash = "sha256-0Z2TmEFH24wETl8V4PaSuSmiUz63mmlsr2l3hMUnY9E=";
+  vendorHash = "sha256-6ZT6uMnI2F+zVDGCOH8WxH/B5herED0ZnGv3RSKvlyI=";
 
   doCheck = false;
 
