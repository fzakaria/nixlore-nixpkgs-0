From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libcec: enable pythonSupport by default
Date: Mon, 12 Oct 2026 18:21:42 +0000
Message-ID: <573303.patch.4029640d93b3@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303/commits/4029640d93b370058bd18dc9a8344cd720278560
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index 38e85a0ebd4c..7992d9c99fcb 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  pythonSupport ? false,
+  pythonSupport ? true,
   python3,
   swig,
   udev,
