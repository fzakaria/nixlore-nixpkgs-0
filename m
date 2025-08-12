From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] searxng: relax valkey constraint
Date: Tue, 12 Aug 2025 22:50:47 +0000
Message-ID: <433224.patch.bbac6e65ccbd@nixpkgs.nixlore.dev>
In-Reply-To: <433224@nixpkgs.nixlore.dev>
References: <433224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433224/commits/bbac6e65ccbd347e71a2755d9119259b3c21ebc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 041dd0834762..12b440445643 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -34,6 +34,7 @@ python.pkgs.toPythonModule (
       "httpx-socks"
       "lxml"
       "pygments"
+      "valkey"
     ];
 
     preBuild =
