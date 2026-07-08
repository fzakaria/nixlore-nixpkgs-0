From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: fix riscv64-linux build
Date: Wed, 08 Jul 2026 08:20:01 +0000
Message-ID: <539503.patch.a6110e0e9fbb@nixpkgs.nixlore.dev>
In-Reply-To: <539503@nixpkgs.nixlore.dev>
References: <539503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539503/commits/a6110e0e9fbb981b4c85fd5f65074eb304bfdd6b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
