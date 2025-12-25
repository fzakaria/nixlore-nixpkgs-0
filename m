From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crusader: add Apache-2.0 to license
Date: Thu, 25 Dec 2025 21:09:26 +0000
Message-ID: <474192.patch.3cf222694f6b@nixpkgs.nixlore.dev>
In-Reply-To: <474192@nixpkgs.nixlore.dev>
References: <474192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474192/commits/3cf222694f6b2086c428c50b7b7d5fca09aec2c3
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crusader/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
index db8a5e5ec3d5..c70d2e2ff951 100644
--- a/pkgs/by-name/cr/crusader/package.nix
+++ b/pkgs/by-name/cr/crusader/package.nix
@@ -79,7 +79,10 @@ rustPlatform.buildRustPackage rec {
     description = "Network throughput and latency tester";
     homepage = "https://github.com/Zoxc/crusader";
     changelog = "https://github.com/Zoxc/crusader/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
     maintainers = with lib.maintainers; [ x123 ];
     platforms = lib.platforms.all;
     mainProgram = "crusader";
