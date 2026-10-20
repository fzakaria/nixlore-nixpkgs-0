From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra-cpp-driver: add riscv64-linux support
Date: Tue, 20 Oct 2026 13:30:55 +0000
Message-ID: <576403.patch.0d325c726d70@nixpkgs.nixlore.dev>
In-Reply-To: <576403@nixpkgs.nixlore.dev>
References: <576403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576403/commits/0d325c726d707c04fe4646a3892d7952df35f207
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cassandra-cpp-driver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cassandra-cpp-driver/package.nix b/pkgs/by-name/ca/cassandra-cpp-driver/package.nix
index 09b794d61339..c094290847be 100644
--- a/pkgs/by-name/ca/cassandra-cpp-driver/package.nix
+++ b/pkgs/by-name/ca/cassandra-cpp-driver/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       binary protocol and Cassandra Query Language v3.
     '';
     license = lib.licenses.asl20;
-    platforms = lib.platforms.x86_64;
+    platforms = lib.platforms.linux;
     homepage = "https://docs.datastax.com/en/developer/cpp-driver/";
     maintainers = [ lib.maintainers.npatsakula ];
   };
