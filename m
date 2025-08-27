From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] gajim: add socks support to httpx
Date: Wed, 27 Aug 2025 08:49:09 +0000
Message-ID: <437452.patch.f9df5921c42e@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/f9df5921c42e4c84b5bf71f9b197f69fd9048848
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7c071784e6814ae689d650a039820d7fc73a64a)
---
 .../applications/networking/instant-messengers/gajim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index fc0c3fbcce09..e1762331b7ec 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -113,6 +113,7 @@ python3.pkgs.buildPythonApplication rec {
       sqlalchemy
       emoji
       httpx
+      httpx.optional-dependencies.socks
       h2
       truststore
     ]
