From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdress: broken due to old cmake in lnd_grpc_rust dependency
Date: Sat, 15 Nov 2025 15:42:46 +0000
Message-ID: <461962.patch.e8988b4ceeb4@nixpkgs.nixlore.dev>
In-Reply-To: <461962@nixpkgs.nixlore.dev>
References: <461962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461962/commits/e8988b4ceeb4b430b150d84190639667930227c2
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdress/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
index 27ac2b33562c..762f9ff04f7c 100644
--- a/pkgs/by-name/ru/rustdress/package.nix
+++ b/pkgs/by-name/ru/rustdress/package.nix
@@ -34,5 +34,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jordan-bravo ];
     mainProgram = "rustdress";
+    broken = true;
   };
 }
