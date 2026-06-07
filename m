From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libressl: set strictDeps to true
Date: Sun, 07 Jun 2026 16:51:44 +0000
Message-ID: <529196.patch.51c373a5d9f3@nixpkgs.nixlore.dev>
In-Reply-To: <529196@nixpkgs.nixlore.dev>
References: <529196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529196/commits/51c373a5d9f35a433a4c599ff14de91df4d3ce6c
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libressl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index bb1249a2c344..87c6b4aa098e 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -28,6 +28,8 @@ let
         inherit hash;
       };
 
+      strictDeps = true;
+
       nativeBuildInputs = [ cmake ];
 
       cmakeFlags = [
