From: "Igor Svistoun" <igor@svistoun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] searxng: fix 2026-01-11 relaxing markdown-it-py
Date: Mon, 16 Feb 2026 21:59:09 +0000
Message-ID: <491181.patch.9553dd44bdb8@nixpkgs.nixlore.dev>
In-Reply-To: <491181@nixpkgs.nixlore.dev>
References: <491181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491181/commits/9553dd44bdb86089c7b7577fbacfaaeb2ed76a98
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddec51db1ebc3ad1ebab693db764c97dcc034706)
---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 55ae013c738a..91f71a07f0a8 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -31,6 +31,7 @@ python.pkgs.toPythonModule (
       "flask-babel"
       "httpx-socks"
       "lxml"
+      "markdown-it-py"
       "msgspec"
       "typer-slim"
       "whitenoise"
