From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: build on Darwin
Date: Thu, 30 Oct 2025 14:00:49 +0000
Message-ID: <456996.patch.22a405b9ddc5@nixpkgs.nixlore.dev>
In-Reply-To: <456996@nixpkgs.nixlore.dev>
References: <456996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456996/commits/22a405b9ddc5f0b790a23c8dc7d92e957a21125f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 11f686c0d75b..49e73751bb98 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
       jfroche
       panicgh
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     # https://github.com/protocolbuffers/protobuf/issues/14492
     broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
