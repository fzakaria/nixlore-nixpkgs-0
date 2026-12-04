From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] tomcat-native: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:26 +0000
Message-ID: <597674.patch.cb81ef6a4bf9@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/cb81ef6a4bf90120fd0cb42ca1434b5c72c73a95
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomcat-native/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomcat-native/package.nix b/pkgs/by-name/to/tomcat-native/package.nix
index aefbb708e455..bf18df2721bc 100644
--- a/pkgs/by-name/to/tomcat-native/package.nix
+++ b/pkgs/by-name/to/tomcat-native/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     homepage = "https://tomcat.apache.org/native-doc/";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ aanderse ];
+    maintainers = [ ];
   };
 }
