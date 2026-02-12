From: "haennetz" <johannes.kress@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cloudlog: add maintainer
Date: Thu, 12 Feb 2026 08:03:17 +0000
Message-ID: <489709.patch.bf7a8d9bae0e@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709/commits/bf7a8d9bae0ed8ad6e7332a78990996e1fd8177a
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73197c5a15ed91595109fc3e6a12c0112292a4e9)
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
