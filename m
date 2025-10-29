From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clight-gui: fix build with CMake 4.0
Date: Wed, 29 Oct 2025 14:44:26 +0000
Message-ID: <456739.patch.a0639f4d27a2@nixpkgs.nixlore.dev>
In-Reply-To: <456739@nixpkgs.nixlore.dev>
References: <456739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456739/commits/a0639f4d27a282b2d5052fb75ef1f1d20db3c181
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clight/clight-gui.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
index 495ebc5024cd..91affa20371e 100644
--- a/pkgs/applications/misc/clight/clight-gui.nix
+++ b/pkgs/applications/misc/clight/clight-gui.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
   };
 
+  CMAKE_POLICY_VERSION_MINIMUM = 3.5;
+
   buildInputs = [
     qtbase
     qtcharts
