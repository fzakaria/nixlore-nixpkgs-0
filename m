From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wvdial: update src
Date: Thu, 18 Dec 2025 04:47:05 +0000
Message-ID: <471882.patch.db882fe0e264@nixpkgs.nixlore.dev>
In-Reply-To: <471882@nixpkgs.nixlore.dev>
References: <471882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471882/commits/db882fe0e2649bb7847d2723497dfe0bceb7e9ff
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://github.com/NixOS/nixpkgs/issues/471645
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
 
