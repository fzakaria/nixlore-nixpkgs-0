From: "skyblocknooobb" <106971790+skyblocknooobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] helium: init at 0.12.3.1
Date: Tue, 19 May 2026 08:55:09 +0000
Message-ID: <521873.patch.01a27cda9719@nixpkgs.nixlore.dev>
In-Reply-To: <521873@nixpkgs.nixlore.dev>
References: <521873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521873/commits/01a27cda9719eba39fe729141b2a1aa0eb879d47
X-GitHub-Login: skyblocknooobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aebc6eae849..e0d06018f77f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9456,6 +9456,8 @@ with pkgs;
   hachoir = with python3Packages; toPythonApplication hachoir;
 
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
+  
+  helium = callPackage ../applications/networking/browsers/helium { };
 
   hydrogen-web-unwrapped =
     callPackage ../applications/networking/instant-messengers/hydrogen-web/unwrapped.nix
