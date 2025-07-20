From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ciscoPacketTracer7: add `meta.mainProgram`
Date: Sun, 20 Jul 2025 09:49:40 +0000
Message-ID: <426866.patch.d8d40ff15914@nixpkgs.nixlore.dev>
In-Reply-To: <426866@nixpkgs.nixlore.dev>
References: <426866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426866/commits/d8d40ff15914810d9292f96e7b1c81d222ce63c5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 630c4d184253..17939dcec49d 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation {
     description = "Network simulation tool from Cisco";
     homepage = "https://www.netacad.com/courses/packet-tracer";
     license = lib.licenses.unfree;
+    mainProgram = "packettracer7";
     maintainers = with lib.maintainers; [
       gepbird
     ];
