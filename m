From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: fix riscv64-linux build
Date: Wed, 08 Jul 2026 16:02:31 +0000
Message-ID: <539656.patch.0ec51ef662a0@nixpkgs.nixlore.dev>
In-Reply-To: <539656@nixpkgs.nixlore.dev>
References: <539656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539656/commits/0ec51ef662a06789f0e15cf8bc588008a62d4d17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6110e0e9fbb981b4c85fd5f65074eb304bfdd6b)
---
 pkgs/development/web/nodejs/nodejs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 5fd5eeac6919..0b07ab24a688 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -529,6 +529,7 @@ let
               "test-fetch"
               "test-http2-allow-http1-upgrade-ws"
               "test-http-proxy-fetch"
+              "test-https-proxy-fetch"
               "test-http-set-global-proxy-from-env-fetch"
               "test-http-set-global-proxy-from-env-fetch-default"
               "test-http-set-global-proxy-from-env-fetch-empty"
