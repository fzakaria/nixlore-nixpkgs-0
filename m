From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mg: add cvengler as maintainer
Date: Tue, 28 Jul 2026 08:10:21 +0000
Message-ID: <546583.patch.159ce2d49672@nixpkgs.nixlore.dev>
In-Reply-To: <546583@nixpkgs.nixlore.dev>
References: <546583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546583/commits/159ce2d49672950283deef5e3618ed8454e8eae0
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mg/mg/package.nix b/pkgs/by-name/mg/mg/package.nix
index 94d3e2016a63..9ef978430e2d 100644
--- a/pkgs/by-name/mg/mg/package.nix
+++ b/pkgs/by-name/mg/mg/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Micro (GNU) Emacs-like text editor";
     homepage = "https://github.com/troglobit/mg";
+    maintainers = with lib.maintainers; [ cve ];
     license = lib.licenses.publicDomain;
     mainProgram = "mg";
     platforms = lib.platforms.all;
