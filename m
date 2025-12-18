From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvdial: update src
Date: Thu, 18 Dec 2025 05:22:57 +0000
Message-ID: <471887.patch.88d779b28748@nixpkgs.nixlore.dev>
In-Reply-To: <471887@nixpkgs.nixlore.dev>
References: <471887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471887/commits/88d779b2874859076de929ae967d8860d144d11f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://github.com/NixOS/nixpkgs/issues/471645
(cherry picked from commit db882fe0e2649bb7847d2723497dfe0bceb7e9ff)
---
 pkgs/by-name/wv/wvdial/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wv/wvdial/package.nix b/pkgs/by-name/wv/wvdial/package.nix
index 6ca28d07665d..89324e783570 100644
--- a/pkgs/by-name/wv/wvdial/package.nix
+++ b/pkgs/by-name/wv/wvdial/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation {
     owner = "retronetworking";
     repo = "wvdial";
     rev = "42d084173cc939586c1963b8835cb00ec56b2823";
+    # "download .tar.gz" has been disabled
+    forceFetchGit = true;
     hash = "sha256-q7pFvpJvv+ZvbN4xxolI9ZRULr+N5sqO9BOXUqSG5v4=";
   };
 
