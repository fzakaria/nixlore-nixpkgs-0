From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] kafka-cmak: fix license
Date: Sat, 05 Sep 2026 00:16:33 +0000
Message-ID: <560052.patch.fb248802c2d1@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/fb248802c2d16ce90fe6674e85cf98b75b1b9351
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafka-cmak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kafka-cmak/package.nix b/pkgs/by-name/ka/kafka-cmak/package.nix
index 073e9f5794ae..45433c183098 100644
--- a/pkgs/by-name/ka/kafka-cmak/package.nix
+++ b/pkgs/by-name/ka/kafka-cmak/package.nix
@@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Cluster Manager for Apache Kafka, previously known as Kafka Manager";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ cafkafk ];
     platforms = lib.platforms.unix;
     mainProgram = "cmak";
