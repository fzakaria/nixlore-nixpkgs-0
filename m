From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: 3.4.20 -> 3.4.21
Date: Sun, 22 Nov 2026 10:01:53 +0000
Message-ID: <591678.patch.74c7b5db8410@nixpkgs.nixlore.dev>
In-Reply-To: <591678@nixpkgs.nixlore.dev>
References: <591678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591678/commits/74c7b5db8410a2f5a95a177264c594e759f4b250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index 294779395f62..d170002ffc41 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mtail";
-  version = "3.4.20";
+  version = "3.4.21";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
     repo = "mtail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MWiOjndeRqAdDDfef8Gy2wVFUlaxw1dj4Tw0kAswO50=";
+    hash = "sha256-jQGAQSjQVX/Jnl4KT9u2ymKbWlKeEugyDe1byd5xUfA=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-Xg3b4qR8qIvFkw1Kh0ip1PoAr096YbTcOteR44oDQWQ=";
+  vendorHash = "sha256-ktnNt/Rym+dPTula8RpDTLG5G4zfsgOvNWj/6Jf+PwY=";
 
   nativeBuildInputs = [
     gotools # goyacc
