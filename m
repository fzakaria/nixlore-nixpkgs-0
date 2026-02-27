From: "Nina Fromm" <nina.fromm@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/outline: Remove references to minio
Date: Fri, 27 Feb 2026 08:27:52 +0000
Message-ID: <494633.patch.4f6f350ec9fa@nixpkgs.nixlore.dev>
In-Reply-To: <494633@nixpkgs.nixlore.dev>
References: <494633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494633/commits/4f6f350ec9fa45258e41ff8ac080bdfa180b2598
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #490996
---
 nixos/modules/services/web-apps/outline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 3617aeff7272..e1bfa8ab47d3 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -128,7 +128,7 @@ in
         To support uploading of images for avatars and document attachments an
         s3-compatible storage can be provided. AWS S3 is recommended for
         redundancy however if you want to keep all file storage local an
-        alternative such as [minio](https://github.com/minio/minio)
+        alternative such as [garage](https://garagehq.deuxfleurs.fr/)
         can be used.
         Local filesystem storage can also be used.
 
@@ -139,7 +139,7 @@ in
         {
           accessKey = "...";
           secretKeyFile = "/somewhere";
-          uploadBucketUrl = "https://minio.example.com";
+          uploadBucketUrl = "https://garage.example.com";
           uploadBucketName = "outline";
           region = "us-east-1";
         }
