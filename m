From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] junixsocket-common: add anish to maintainers
Date: Wed, 18 Mar 2026 20:54:47 +0000
Message-ID: <501144.patch.d40b84e7cf74@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/d40b84e7cf74216c6b14a577163b8b8c7093ba72
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ju/junixsocket-common/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/junixsocket-common/package.nix b/pkgs/by-name/ju/junixsocket-common/package.nix
index b1df42ca3104..5ff5893386b6 100644
--- a/pkgs/by-name/ju/junixsocket-common/package.nix
+++ b/pkgs/by-name/ju/junixsocket-common/package.nix
@@ -13,6 +13,9 @@ fetchMavenArtifact {
     description = "Java/JNI library that allows the use of Unix Domain Sockets (AF_UNIX sockets) and other socket types, such as AF_TIPC and AF_VSOCK, from Java, using the standard Socket API";
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-    maintainers = [ lib.maintainers.vog ];
+    maintainers = with lib.maintainers; [
+      vog
+      anish
+    ];
   };
 }
