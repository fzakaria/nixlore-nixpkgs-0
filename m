From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] searxng: relax flask-babel
Date: Sat, 23 Aug 2025 22:48:55 +0000
Message-ID: <436306.patch.28ca9a1587ad@nixpkgs.nixlore.dev>
In-Reply-To: <436306@nixpkgs.nixlore.dev>
References: <436306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436306/commits/28ca9a1587ad56a2987e31682647541edd6ff5b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 21f265ff3721..9f7506665a40 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -32,6 +32,7 @@ python.pkgs.toPythonModule (
     pythonRelaxDeps = [
       "certifi"
       "flask"
+      "flask-babel"
       "httpx-socks"
       "lxml"
     ];
