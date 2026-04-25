From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zkfuse: set meta.description
Date: Sat, 25 Apr 2026 22:45:20 +0000
Message-ID: <513509.patch.e4df0dba66f6@nixpkgs.nixlore.dev>
In-Reply-To: <513509@nixpkgs.nixlore.dev>
References: <513509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513509/commits/e4df0dba66f674a1ed67032631416a33c19e8697
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zkfuse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zk/zkfuse/package.nix b/pkgs/by-name/zk/zkfuse/package.nix
index 099614df6bcd..3751f1e4dda5 100644
--- a/pkgs/by-name/zk/zkfuse/package.nix
+++ b/pkgs/by-name/zk/zkfuse/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    description = "Utility to mount a Zookeeper instance as a file-system";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ztzg ];
     license = lib.licenses.asl20;
