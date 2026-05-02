From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sesh: use __structuredAttrs
Date: Sat, 02 May 2026 23:30:17 +0000
Message-ID: <515996.patch.abd4c3beffeb@nixpkgs.nixlore.dev>
In-Reply-To: <515996@nixpkgs.nixlore.dev>
References: <515996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515996/commits/abd4c3beffeb69f8e338873e0179ffc075baca69
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/se/sesh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index 5b5bffdadd70..ce1a5d98f63b 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -9,6 +9,7 @@
 buildGoModule (finalAttrs: {
   pname = "sesh";
   version = "2.26.1";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     go-mockery
