From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] grpc-health-probe: Add changelog
Date: Wed, 12 Nov 2025 21:48:41 +0000
Message-ID: <461058.patch.e5357720669f@nixpkgs.nixlore.dev>
In-Reply-To: <461058@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058/commits/e5357720669f58029b88805034db9a0bc2090777
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index e7b45e5b8b1b..70802d27b2bb 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -35,6 +35,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "command-line tool to perform health-checks for gRPC applications";
     homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
+    changelog = "https://github.com/grpc-ecosystem/grpc-health-probe/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ jpds ];
     mainProgram = "grpc-health-probe";
