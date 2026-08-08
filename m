From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libei: replace systemd dependency with systemdLibs
Date: Sat, 08 Aug 2026 02:04:39 +0000
Message-ID: <550366.patch.1130116c46fe@nixpkgs.nixlore.dev>
In-Reply-To: <550366@nixpkgs.nixlore.dev>
References: <550366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550366/commits/1130116c46fe945d7039fee0f8e5801089ea352b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libei/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
index 4724fb81451f..d7c6559976f1 100644
--- a/pkgs/by-name/li/libei/package.nix
+++ b/pkgs/by-name/li/libei/package.nix
@@ -11,7 +11,7 @@
   pkg-config,
   protobuf,
   protobufc,
-  systemd,
+  systemdLibs,
   buildPackages,
   epoll-shim,
   basu,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     protobufc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     basu
