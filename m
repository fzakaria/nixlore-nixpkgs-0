From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searxng: relax setproctitle
Date: Sat, 20 Sep 2025 16:54:05 +0000
Message-ID: <444696.patch.fd5cb983e00e@nixpkgs.nixlore.dev>
In-Reply-To: <444696@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696/commits/fd5cb983e00ebeff085cd28a7da0264bc490634c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index a4c214de36df..c97ce8b2c1fd 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -32,6 +32,7 @@ python.pkgs.toPythonModule (
       "httpx-socks"
       "lxml"
       "typer-slim"
+      "setproctitle"
     ];
 
     preBuild =
