From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update package.nix
Date: Sat, 15 Aug 2026 17:15:24 +0000
Message-ID: <553041.patch.624701875811@nixpkgs.nixlore.dev>
In-Reply-To: <553041@nixpkgs.nixlore.dev>
References: <553041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553041/commits/6247018758118466c67a14162deb34ce291830c4
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 84868f47460c..03d663f5b466 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -234,3 +234,5 @@ let
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
   };
 });
+in 
+openvino
