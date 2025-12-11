From: "haennetz" <johannes.kress@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudlog: add maintainer
Date: Thu, 11 Dec 2025 14:34:26 +0000
Message-ID: <469909.patch.73197c5a15ed@nixpkgs.nixlore.dev>
In-Reply-To: <469909@nixpkgs.nixlore.dev>
References: <469909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469909/commits/73197c5a15ed91595109fc3e6a12c0112292a4e9
X-GitHub-Login: Haennetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlog/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
index 43401869f0d9..9c82b212717d 100644
--- a/pkgs/by-name/cl/cloudlog/package.nix
+++ b/pkgs/by-name/cl/cloudlog/package.nix
@@ -40,6 +40,9 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     homepage = "https://www.magicbug.co.uk/cloudlog";
     platforms = php.meta.platforms;
-    maintainers = with lib.maintainers; [ melling ];
+    maintainers = with lib.maintainers; [
+      melling
+      haennetz
+    ];
   };
 }
