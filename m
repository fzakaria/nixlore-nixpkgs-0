From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: adjust desktop item
Date: Sun, 06 Sep 2026 11:43:53 +0000
Message-ID: <560504.patch.ee6e3694e6a9@nixpkgs.nixlore.dev>
In-Reply-To: <560504@nixpkgs.nixlore.dev>
References: <560504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560504/commits/ee6e3694e6a9c7c50cf7db55b9b378227a8f6911
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 3d398335108e..60aa62fd9aa5 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -94,10 +94,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
       icon = "localsend";
       desktopName = "LocalSend";
       startupWMClass = "localsend_app";
-      genericName = "An open source cross-platform alternative to AirDrop";
+      comment = meta.description;
+      genericName = "File Transfer";
       categories = [
         "GTK"
         "FileTransfer"
+        "Network"
         "Utility"
       ];
       keywords = [
