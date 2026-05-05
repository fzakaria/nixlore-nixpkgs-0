From: "sonowz" <dnsdhrj123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: Add missing dependency grpcio to google_cloud
Date: Tue, 05 May 2026 09:09:21 +0000
Message-ID: <516793.patch.5160f2c4ee25@nixpkgs.nixlore.dev>
In-Reply-To: <516793@nixpkgs.nixlore.dev>
References: <516793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516793/commits/5160f2c4ee2533c91f9efbd44717acbacef7ce53
X-GitHub-Login: sonowz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 1bdac54022df..aa756f8076fb 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2204,6 +2204,7 @@
       ps: with ps; [
         google-cloud-speech
         google-cloud-texttospeech
+        grpcio
       ];
     "google_drive" =
       ps: with ps; [
