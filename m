From: "alexdesiqueira" <alexandre.siqueira@unesp.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: add dbus-next as a dependency to throttled.py
Date: Thu, 09 Jul 2026 19:24:01 +0000
Message-ID: <540092.patch.4771a1de8823@nixpkgs.nixlore.dev>
In-Reply-To: <540092@nixpkgs.nixlore.dev>
References: <540092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540092/commits/4771a1de8823eddc30c57fa8cb4cc16c5fe033d7
X-GitHub-Login: alexdesiqueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throttled/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 4d8736e28d0c..30b895ea8f0e 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonPath = with python3Packages; [
     configparser
+    dbus-next
     dbus-python
     pygobject3
   ];
